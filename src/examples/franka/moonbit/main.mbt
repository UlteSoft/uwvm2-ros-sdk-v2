fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_position(data, len, 1) != Some(13830554455654793216UL) { abort("position") }
  if read_bits_position(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_desired_position(data, len, 1) != Some(4607182418800017408UL) { abort("desired_position") }
  if read_bits_desired_position(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_commanded_position(data, len, 1) != Some(13830554455654793216UL) { abort("commanded_position") }
  if read_bits_commanded_position(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_commanded_velocity(data, len, 1) != Some(13812540057145311232UL) { abort("commanded_velocity") }
  if read_bits_commanded_velocity(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_commanded_acceleration(data, len, 1) != Some(13821547256400052224UL) { abort("commanded_acceleration") }
  if read_bits_commanded_acceleration(data, len - 1, 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 63, 242, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 191, 232, 0, 0, 0, 0, 0, 0, 63, 240, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 63, 160, 0, 0, 0, 0, 0, 0, 191, 176, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0]
  check(be, be.length())
}
