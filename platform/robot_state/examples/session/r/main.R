repeat {
  status <- guest_connect(3985133563, 8192)
  if (status != 11) break
}
stopifnot(status == 0)
repeat {
  status <- guest_poll()
  if (status != 11) break
}
ok <- status == 0 && guest_size() > 0 && guest_byte_at(0) == 87 && guest_read(0, 0, 0) == 2
repeat {
  status <- guest_disconnect()
  if (status != 11) break
}
stopifnot(ok, status == 0, guest_size() == 0)
