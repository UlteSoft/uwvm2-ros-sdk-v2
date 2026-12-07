package main
import "wros:platform"
check :: proc(data: []u8) {
    v_pin, ok_pin := platform.read_pin(data)
    if !ok_pin || v_pin != 6 do panic("pin")
    _, bad_pin := platform.read_pin(data[:len(data)-1])
    if bad_pin do panic("trunc")
    v_state, ok_state := platform.read_state(data)
    if !ok_state || v_state != true do panic("state")
    _, bad_state := platform.read_state(data[:len(data)-1])
    if bad_state do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
    be := [?]u8{
    0x00, 0x00, 0x00, 0x00, 0x06, 0x01
    }
    check(be[:])
}
