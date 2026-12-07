fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_feedback_id_identifier(data, len) != Some(1234UL) { abort("feedback_id_identifier") }
  if read_bits_feedback_id_identifier(data, len - 1) != None { abort("trunc") }
  if read_bits_jitter_comm(data, len) != Some(150UL) { abort("jitter_comm") }
  if read_bits_jitter_comm(data, len - 1) != None { abort("trunc") }
  if read_bits_voltage(data, len) != Some(1111359488UL) { abort("voltage") }
  if read_bits_voltage(data, len - 1) != None { abort("trunc") }
  if read_bits_temperature_motor(data, len) != Some(1109983232UL) { abort("temperature_motor") }
  if read_bits_temperature_motor(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
}
