package main
import "wros:platform"
check :: proc(data: []u8) {
    v_digital_1, ok_digital_1 := platform.read_digital_1(data)
    if !ok_digital_1 || v_digital_1 != 1 do panic("digital_1")
    _, bad_digital_1 := platform.read_digital_1(data[:len(data)-1])
    if bad_digital_1 do panic("trunc")
    v_digital_2, ok_digital_2 := platform.read_digital_2(data)
    if !ok_digital_2 || v_digital_2 != 0 do panic("digital_2")
    _, bad_digital_2 := platform.read_digital_2(data[:len(data)-1])
    if bad_digital_2 do panic("trunc")
    v_analog_1, ok_analog_1 := platform.read_analog_1(data)
    if !ok_analog_1 || v_analog_1 != 1.25 do panic("analog_1")
    _, bad_analog_1 := platform.read_analog_1(data[:len(data)-1])
    if bad_analog_1 do panic("trunc")
    v_analog_2, ok_analog_2 := platform.read_analog_2(data)
    if !ok_analog_2 || v_analog_2 != 3.5 do panic("analog_2")
    _, bad_analog_2 := platform.read_analog_2(data[:len(data)-1])
    if bad_analog_2 do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
}
