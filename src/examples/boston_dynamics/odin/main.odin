package main
import "wros:platform"
check :: proc(data: []u8) {
    v_x, ok_x := platform.read_x(data, 1)
    if !ok_x || v_x != -0.5 do panic("x")
    _, bad_x := platform.read_x(data[:len(data)-1], 1)
    if bad_x do panic("trunc")
    _, oob_x := platform.read_x(data, -1)
    if oob_x do panic("oob")
    v_y, ok_y := platform.read_y(data, 1)
    if !ok_y || v_y != 1.25 do panic("y")
    _, bad_y := platform.read_y(data[:len(data)-1], 1)
    if bad_y do panic("trunc")
    _, oob_y := platform.read_y(data, -1)
    if oob_y do panic("oob")
    v_z, ok_z := platform.read_z(data, 1)
    if !ok_z || v_z != 0.75 do panic("z")
    _, bad_z := platform.read_z(data[:len(data)-1], 1)
    if bad_z do panic("trunc")
    _, oob_z := platform.read_z(data, -1)
    if oob_z do panic("oob")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
}
