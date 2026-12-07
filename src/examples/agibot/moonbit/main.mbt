fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_position(data, len) != Some(4602678819172646912UL) { abort("position") }
  if read_bits_position(data, len - 1) != None { abort("trunc") }
  if read_bits_velocity(data, len) != Some(13821547256400052224UL) { abort("velocity") }
  if read_bits_velocity(data, len - 1) != None { abort("trunc") }
  if read_bits_effort(data, len) != Some(4610560118520545280UL) { abort("effort") }
  if read_bits_effort(data, len - 1) != None { abort("trunc") }
  if read_bits_error_code(data, len) != Some(257UL) { abort("error_code") }
  if read_bits_error_code(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0, 63, 252, 0, 0, 0, 0, 0, 0, 1, 1]
  check(be, be.length())
}
