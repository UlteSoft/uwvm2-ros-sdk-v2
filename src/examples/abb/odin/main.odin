package main
import "wros:platform"
check :: proc(data: []u8) {
    v_x, ok_x := platform.read_x(data)
    if !ok_x || v_x != 12.5 do panic("x")
    _, bad_x := platform.read_x(data[:len(data)-1])
    if bad_x do panic("trunc")
    v_y, ok_y := platform.read_y(data)
    if !ok_y || v_y != -2.75 do panic("y")
    _, bad_y := platform.read_y(data[:len(data)-1])
    if bad_y do panic("trunc")
    v_z, ok_z := platform.read_z(data)
    if !ok_z || v_z != 0.5 do panic("z")
    _, bad_z := platform.read_z(data[:len(data)-1])
    if bad_z do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
}
