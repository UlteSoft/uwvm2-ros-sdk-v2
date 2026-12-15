import wros_guest as guest

status = guest.connect(3985133563, 8192)
while status == 11:
    status = guest.connect(3985133563, 8192)
if status:
    raise RuntimeError("connect")
try:
    status = guest.poll()
    while status == 11:
        status = guest.poll()
    if status or not guest.size() or guest.byte_at(0) != 87 or guest.read(0, 0, 0) != 2:
        raise RuntimeError("invalid observation")
finally:
    status = guest.disconnect()
    while status == 11:
        status = guest.disconnect()
    if status or guest.size():
        raise RuntimeError("disconnect")
