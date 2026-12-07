package main
import "wros:platform"
check :: proc(data: []u8) {
    v_status, ok_status := platform.read_status(data)
    if !ok_status || v_status != 3 do panic("status")
    _, bad_status := platform.read_status(data[:len(data)-1])
    if bad_status do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
    be := [?]u8{
    0x00, 0x00, 0x00, 0x00, 0x03
    }
    check(be[:])
}
