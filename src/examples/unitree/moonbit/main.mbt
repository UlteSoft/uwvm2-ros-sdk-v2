fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_soc(data, len) != Some(85UL) { abort("soc") }
  if read_bits_soc(data, len - 1) != None { abort("trunc") }
  if read_bits_current(data, len) != Some(4294966046UL) { abort("current") }
  if read_bits_current(data, len - 1) != None { abort("trunc") }
  if read_bits_cycle(data, len) != Some(42UL) { abort("cycle") }
  if read_bits_cycle(data, len - 1) != None { abort("trunc") }
  if read_bits_cell_vol(data, len, 1) != Some(3980UL) { abort("cell_vol") }
  if read_bits_cell_vol(data, len - 1, 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 0, 0, 0, 85, 255, 255, 251, 30, 0, 42, 0, 0, 0, 0, 0, 0, 15, 140, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  check(be, be.length())
}
