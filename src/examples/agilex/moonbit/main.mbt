fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_soc(data, len) != Some(4634872519633928192UL) { abort("soc") }
  if read_bits_soc(data, len - 1) != None { abort("trunc") }
  if read_bits_battery_voltage(data, len) != Some(4631987401122643968UL) { abort("battery_voltage") }
  if read_bits_battery_voltage(data, len - 1) != None { abort("trunc") }
  if read_bits_battery_current(data, len) != Some(13832806255468478464UL) { abort("battery_current") }
  if read_bits_battery_current(data, len - 1) != None { abort("trunc") }
  if read_bits_alarm_status_1(data, len) != Some(2UL) { abort("alarm_status_1") }
  if read_bits_alarm_status_1(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
}
