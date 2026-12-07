package main
import "wros:platform"
check :: proc(data: []u8) {
    v_position, ok_position := platform.read_position(data)
    if !ok_position || v_position != 0.5 do panic("position")
    _, bad_position := platform.read_position(data[:len(data)-1])
    if bad_position do panic("trunc")
    v_velocity, ok_velocity := platform.read_velocity(data)
    if !ok_velocity || v_velocity != -0.25 do panic("velocity")
    _, bad_velocity := platform.read_velocity(data[:len(data)-1])
    if bad_velocity do panic("trunc")
    v_effort, ok_effort := platform.read_effort(data)
    if !ok_effort || v_effort != 1.75 do panic("effort")
    _, bad_effort := platform.read_effort(data[:len(data)-1])
    if bad_effort do panic("trunc")
    v_error_code, ok_error_code := platform.read_error_code(data)
    if !ok_error_code || v_error_code != 257 do panic("error_code")
    _, bad_error_code := platform.read_error_code(data[:len(data)-1])
    if bad_error_code do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
    be := [?]u8{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d,
    0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xbf, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xfc, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x01
    }
    check(be[:])
}
