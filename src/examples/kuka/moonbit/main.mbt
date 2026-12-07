fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_cycle_time(data, len) != Some(2UL) { abort("cycle_time") }
  if read_bits_cycle_time(data, len - 1) != None { abort("trunc") }
  if read_bits_drives_powered(data, len) != Some(1UL) { abort("drives_powered") }
  if read_bits_drives_powered(data, len - 1) != None { abort("trunc") }
  if read_bits_guard_stop(data, len) != Some(0UL) { abort("guard_stop") }
  if read_bits_guard_stop(data, len - 1) != None { abort("trunc") }
  if read_bits_operation_mode(data, len) != Some(3UL) { abort("operation_mode") }
  if read_bits_operation_mode(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 0, 2, 1, 0, 0, 0, 0, 3, 0]
  check(be, be.length())
}
