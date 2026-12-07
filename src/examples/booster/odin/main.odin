package main
import "wros:platform"
check :: proc(data: []u8) {
    v_rpy, ok_rpy := platform.read_rpy(data, 1)
    if !ok_rpy || v_rpy != 0.25 do panic("rpy")
    _, bad_rpy := platform.read_rpy(data[:len(data)-1], 1)
    if bad_rpy do panic("trunc")
    _, oob_rpy := platform.read_rpy(data, -1)
    if oob_rpy do panic("oob")
    v_gyro, ok_gyro := platform.read_gyro(data, 1)
    if !ok_gyro || v_gyro != -1.5 do panic("gyro")
    _, bad_gyro := platform.read_gyro(data[:len(data)-1], 1)
    if bad_gyro do panic("trunc")
    _, oob_gyro := platform.read_gyro(data, -1)
    if oob_gyro do panic("oob")
    v_acc, ok_acc := platform.read_acc(data, 1)
    if !ok_acc || v_acc != 9.75 do panic("acc")
    _, bad_acc := platform.read_acc(data[:len(data)-1], 1)
    if bad_acc do panic("trunc")
    _, oob_acc := platform.read_acc(data, -1)
    if oob_acc do panic("oob")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
    be := [?]u8{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3e, 0x80, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xc0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x41, 0x1c, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
    }
    check(be[:])
}
