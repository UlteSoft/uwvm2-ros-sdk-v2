package main
import "wros:platform"
check :: proc(data: []u8) {
    v_roll, ok_roll := platform.read_roll(data)
    if !ok_roll || v_roll != 0.25 do panic("roll")
    _, bad_roll := platform.read_roll(data[:len(data)-1])
    if bad_roll do panic("trunc")
    v_yaw, ok_yaw := platform.read_yaw(data)
    if !ok_yaw || v_yaw != -0.75 do panic("yaw")
    _, bad_yaw := platform.read_yaw(data[:len(data)-1])
    if bad_yaw do panic("trunc")
    v_omega_z, ok_omega_z := platform.read_omega_z(data)
    if !ok_omega_z || v_omega_z != 1.5 do panic("omega_z")
    _, bad_omega_z := platform.read_omega_z(data[:len(data)-1])
    if bad_omega_z do panic("trunc")
    v_acc_z, ok_acc_z := platform.read_acc_z(data)
    if !ok_acc_z || v_acc_z != 9.5 do panic("acc_z")
    _, bad_acc_z := platform.read_acc_z(data[:len(data)-1])
    if bad_acc_z do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
    be := [?]u8{
    0x00, 0x00, 0x00, 0x00, 0x3e, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbf, 0x40, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x41, 0x18, 0x00, 0x00
    }
    check(be[:])
}
