package main
import "wros:platform"
check :: proc(data: []u8) {
    v_position, ok_position := platform.read_position(data, 1)
    if !ok_position || v_position != -1.0 do panic("position")
    _, bad_position := platform.read_position(data[:len(data)-1], 1)
    if bad_position do panic("trunc")
    _, oob_position := platform.read_position(data, -1)
    if oob_position do panic("oob")
    v_desired_position, ok_desired_position := platform.read_desired_position(data, 1)
    if !ok_desired_position || v_desired_position != 1.0 do panic("desired_position")
    _, bad_desired_position := platform.read_desired_position(data[:len(data)-1], 1)
    if bad_desired_position do panic("trunc")
    _, oob_desired_position := platform.read_desired_position(data, -1)
    if oob_desired_position do panic("oob")
    v_commanded_position, ok_commanded_position := platform.read_commanded_position(data, 1)
    if !ok_commanded_position || v_commanded_position != -1.0 do panic("commanded_position")
    _, bad_commanded_position := platform.read_commanded_position(data[:len(data)-1], 1)
    if bad_commanded_position do panic("trunc")
    _, oob_commanded_position := platform.read_commanded_position(data, -1)
    if oob_commanded_position do panic("oob")
    v_commanded_velocity, ok_commanded_velocity := platform.read_commanded_velocity(data, 1)
    if !ok_commanded_velocity || v_commanded_velocity != -0.0625 do panic("commanded_velocity")
    _, bad_commanded_velocity := platform.read_commanded_velocity(data[:len(data)-1], 1)
    if bad_commanded_velocity do panic("trunc")
    _, oob_commanded_velocity := platform.read_commanded_velocity(data, -1)
    if oob_commanded_velocity do panic("oob")
    v_commanded_acceleration, ok_commanded_acceleration := platform.read_commanded_acceleration(data, 1)
    if !ok_commanded_acceleration || v_commanded_acceleration != -0.25 do panic("commanded_acceleration")
    _, bad_commanded_acceleration := platform.read_commanded_acceleration(data[:len(data)-1], 1)
    if bad_commanded_acceleration do panic("trunc")
    _, oob_commanded_acceleration := platform.read_commanded_acceleration(data, -1)
    if oob_commanded_acceleration do panic("oob")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
    be := [?]u8{
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xf2, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbf, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xe8, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xf0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xa0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbf, 0xb0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xc0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xbf, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    }
    check(be[:])
}
