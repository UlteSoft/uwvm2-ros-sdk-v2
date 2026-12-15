import wros_guest

proc stateMain(): int32 {.exportc: "state_main", cdecl.} =
  var status = connect(3985133563'u32, 8192)
  while status == 11: status = connect(3985133563'u32, 8192)
  if status != 0: return status
  status = poll()
  while status == 11: status = poll()
  let ok = status == 0 and size() > 0 and byteAt(0) == 87 and read(0, 0, 0) == 2.0
  status = disconnect()
  while status == 11: status = disconnect()
  if ok and status == 0 and size() == 0: return 0
  return 1
