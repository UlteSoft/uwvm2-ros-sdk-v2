package main
import "wros:platform"
check :: proc(data: []u8) {
    v_x, ok_x := platform.read_x(data)
    if !ok_x || v_x != 0.5 do panic("x")
    _, bad_x := platform.read_x(data[:len(data)-1])
    if bad_x do panic("trunc")
    v_y, ok_y := platform.read_y(data)
    if !ok_y || v_y != -0.5 do panic("y")
    _, bad_y := platform.read_y(data[:len(data)-1])
    if bad_y do panic("trunc")
    v_z, ok_z := platform.read_z(data)
    if !ok_z || v_z != 0.5 do panic("z")
    _, bad_z := platform.read_z(data[:len(data)-1])
    if bad_z do panic("trunc")
    v_w, ok_w := platform.read_w(data)
    if !ok_w || v_w != 0.5 do panic("w")
    _, bad_w := platform.read_w(data[:len(data)-1])
    if bad_w do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
    be := [?]u8{
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbf, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    }
    check(be[:])
    check(s[4:])
}
