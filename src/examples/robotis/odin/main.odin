package main
import "wros:platform"
check :: proc(data: []u8) {
    v_bumper, ok_bumper := platform.read_bumper(data)
    if !ok_bumper || v_bumper != 3 do panic("bumper")
    _, bad_bumper := platform.read_bumper(data[:len(data)-1])
    if bad_bumper do panic("trunc")
    v_left_encoder, ok_left_encoder := platform.read_left_encoder(data)
    if !ok_left_encoder || v_left_encoder != -105 do panic("left_encoder")
    _, bad_left_encoder := platform.read_left_encoder(data[:len(data)-1])
    if bad_left_encoder do panic("trunc")
    v_right_encoder, ok_right_encoder := platform.read_right_encoder(data)
    if !ok_right_encoder || v_right_encoder != 300 do panic("right_encoder")
    _, bad_right_encoder := platform.read_right_encoder(data[:len(data)-1])
    if bad_right_encoder do panic("trunc")
    v_battery, ok_battery := platform.read_battery(data)
    if !ok_battery || v_battery != 12.25 do panic("battery")
    _, bad_battery := platform.read_battery(data[:len(data)-1])
    if bad_battery do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
}
