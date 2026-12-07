package main
import "wros:platform"
check :: proc(data: []u8) {
    v_joint_error, ok_joint_error := platform.read_joint_error(data, 1)
    if !ok_joint_error || v_joint_error != 258 do panic("joint_error")
    _, bad_joint_error := platform.read_joint_error(data[:len(data)-1], 1)
    if bad_joint_error do panic("trunc")
    _, oob_joint_error := platform.read_joint_error(data, -1)
    if oob_joint_error do panic("oob")
    v_dof, ok_dof := platform.read_dof(data)
    if !ok_dof || v_dof != 2 do panic("dof")
    _, bad_dof := platform.read_dof(data[:len(data)-1])
    if bad_dof do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
    be := [?]u8{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x01, 0x02,
    0x02
    }
    check(be[:])
}
