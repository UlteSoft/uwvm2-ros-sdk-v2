package main
import "wros:platform"
check :: proc(data: []u8) {
    v_is_enable, ok_is_enable := platform.read_is_enable(data)
    if !ok_is_enable || v_is_enable != false do panic("is_enable")
    _, bad_is_enable := platform.read_is_enable(data[:len(data)-1])
    if bad_is_enable do panic("trunc")
    v_is_connected, ok_is_connected := platform.read_is_connected(data)
    if !ok_is_connected || v_is_connected != true do panic("is_connected")
    _, bad_is_connected := platform.read_is_connected(data[:len(data)-1])
    if bad_is_connected do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
    be := [?]u8{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x01
    }
    check(be[:])
}
