fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_charge_state(data, len) != Some(3UL) { abort("charge_state") }
  if read_bits_charge_state(data, len - 1) != None { abort("trunc") }
  if read_bits_battery_percentage(data, len) != Some(1116143616UL) { abort("battery_percentage") }
  if read_bits_battery_percentage(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
}
