status = WrosGuest.connect(3985133563.0, 8192)
status = WrosGuest.connect(3985133563.0, 8192) while status == 11
raise "connect" unless status == 0
status = WrosGuest.poll
status = WrosGuest.poll while status == 11
ok = status == 0 && WrosGuest.size > 0 && WrosGuest.byte_at(0) == 87 && WrosGuest.read(0,0,0) == 2.0
status = WrosGuest.disconnect
status = WrosGuest.disconnect while status == 11
raise "session" unless ok && status == 0 && WrosGuest.size == 0
