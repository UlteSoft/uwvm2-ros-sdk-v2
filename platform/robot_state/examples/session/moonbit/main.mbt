fn main {
  let mut status = connect(3985133563U, 8192U)
  while status == 11 { status = connect(3985133563U, 8192U) }
  if status == 0 {
    status = poll()
    while status == 11 { status = poll() }
  }
  let valid = status == 0 && size() > 0 && byte_at(0U) == 87 && read(0U, 0U, 0U) == 2.0
  status = disconnect()
  while status == 11 { status = disconnect() }
  guard valid && status == 0 && size() == 0 else { abort("session failed") }
}
