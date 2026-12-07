fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_rank(data, len) != Some(2UL) { abort("rank") }
  if read_bits_rank(data, len - 1) != None { abort("trunc") }
  if read_bits_dims(data, len, 1) != Some(640UL) { abort("dims") }
  if read_bits_dims(data, len - 1, 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 128]
  check(be, be.length())
}
