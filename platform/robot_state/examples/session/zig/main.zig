const guest = @import("session.zig");

export fn state_main() i32 {
    var status = guest.connect(3985133563, 8192);
    while (status == 11) status = guest.connect(3985133563, 8192);
    if (status != 0) return status;
    status = guest.poll();
    while (status == 11) status = guest.poll();
    const ok = status == 0 and guest.size() > 0 and guest.byteAt(0) == 87 and guest.read(0, 0, 0) == 2.0;
    status = guest.disconnect();
    while (status == 11) status = guest.disconnect();
    return if (ok and status == 0 and guest.size() == 0) 0 else 1;
}
