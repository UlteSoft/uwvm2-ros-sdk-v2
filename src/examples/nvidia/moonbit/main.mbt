fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_left_ticks(data, len) != Some(305419896UL) { abort("left_ticks") }
  if read_bits_left_ticks(data, len - 1) != None { abort("trunc") }
  if read_bits_right_ticks(data, len) != Some(7654321UL) { abort("right_ticks") }
  if read_bits_right_ticks(data, len - 1) != None { abort("trunc") }
  if read_bits_encoder_timestamp(data, len) != Some(4294967301UL) { abort("encoder_timestamp") }
  if read_bits_encoder_timestamp(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 18, 52, 86, 120, 0, 116, 203, 177, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 5]
  check(be, be.length())
}
