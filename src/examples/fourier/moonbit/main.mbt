fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_timestamp(data, len) != Some(4294967302UL) { abort("timestamp") }
  if read_bits_timestamp(data, len - 1) != None { abort("trunc") }
  if read_bits_q(data, len, 1) != Some(13817043656772681728UL) { abort("q") }
  if read_bits_q(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_q_dot(data, len, 1) != Some(4602678819172646912UL) { abort("q_dot") }
  if read_bits_q_dot(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_lf_touch(data, len) != Some(4598175219545276416UL) { abort("lf_touch") }
  if read_bits_lf_touch(data, len - 1) != None { abort("trunc") }
  if read_bits_rf_touch(data, len) != Some(4604930618986332160UL) { abort("rf_touch") }
  if read_bits_rf_touch(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
}
