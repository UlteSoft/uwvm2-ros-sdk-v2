package main
import "wros:platform"
check :: proc(data: []u8) {
    v_state, ok_state := platform.read_state(data)
    if !ok_state || v_state != 3 do panic("state")
    _, bad_state := platform.read_state(data[:len(data)-1])
    if bad_state do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
}
