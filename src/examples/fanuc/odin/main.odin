package main
import "wros:platform"
check :: proc(data: []u8) {
    v_force_x, ok_force_x := platform.read_force_x(data)
    if !ok_force_x || v_force_x != -2.5 do panic("force_x")
    _, bad_force_x := platform.read_force_x(data[:len(data)-1])
    if bad_force_x do panic("trunc")
    v_force_z, ok_force_z := platform.read_force_z(data)
    if !ok_force_z || v_force_z != 8.25 do panic("force_z")
    _, bad_force_z := platform.read_force_z(data[:len(data)-1])
    if bad_force_z do panic("trunc")
    v_moment_z, ok_moment_z := platform.read_moment_z(data)
    if !ok_moment_z || v_moment_z != -0.125 do panic("moment_z")
    _, bad_moment_z := platform.read_moment_z(data[:len(data)-1])
    if bad_moment_z do panic("trunc")
    v_fs_type, ok_fs_type := platform.read_fs_type(data)
    if !ok_fs_type || v_fs_type != 2 do panic("fs_type")
    _, bad_fs_type := platform.read_fs_type(data[:len(data)-1])
    if bad_fs_type do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
    be := [?]u8{
    0x00, 0x00, 0x00, 0x00, 0xc0, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x41, 0x04, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbe, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02
    }
    check(be[:])
}
