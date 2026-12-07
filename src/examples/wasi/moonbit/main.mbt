fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_fs_filetype(data, len) != Some(4UL) { abort("fs_filetype") }
  if read_bits_fs_filetype(data, len - 1) != None { abort("trunc") }
  if read_bits_fs_flags(data, len) != Some(1UL) { abort("fs_flags") }
  if read_bits_fs_flags(data, len - 1) != None { abort("trunc") }
  if read_bits_fs_rights_base(data, len) != Some(66UL) { abort("fs_rights_base") }
  if read_bits_fs_rights_base(data, len - 1) != None { abort("trunc") }
  if read_bits_fs_rights_inheriting(data, len) != Some(4294967297UL) { abort("fs_rights_inheriting") }
  if read_bits_fs_rights_inheriting(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
}
