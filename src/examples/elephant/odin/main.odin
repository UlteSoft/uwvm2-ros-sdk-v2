package main
import "wros:platform"
check :: proc(data: []u8) {
    v_status, ok_status := platform.read_status(data)
    if !ok_status || v_status != true do panic("status")
    _, bad_status := platform.read_status(data[:len(data)-1])
    if bad_status do panic("trunc")
    v_pin1, ok_pin1 := platform.read_pin1(data)
    if !ok_pin1 || v_pin1 != -1 do panic("pin1")
    _, bad_pin1 := platform.read_pin1(data[:len(data)-1])
    if bad_pin1 do panic("trunc")
    v_pin2, ok_pin2 := platform.read_pin2(data)
    if !ok_pin2 || v_pin2 != 2 do panic("pin2")
    _, bad_pin2 := platform.read_pin2(data[:len(data)-1])
    if bad_pin2 do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
}
