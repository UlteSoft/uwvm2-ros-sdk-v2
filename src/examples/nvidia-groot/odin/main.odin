package main
import "wros:platform"
check :: proc(data: []u8) {
    v_eef_9d, ok_eef_9d := platform.read_eef_9d(data, 1)
    if !ok_eef_9d || v_eef_9d != 0.125 do panic("eef_9d")
    _, bad_eef_9d := platform.read_eef_9d(data[:len(data)-1], 1)
    if bad_eef_9d do panic("trunc")
    _, oob_eef_9d := platform.read_eef_9d(data, -1)
    if oob_eef_9d do panic("oob")
    v_gripper_position, ok_gripper_position := platform.read_gripper_position(data)
    if !ok_gripper_position || v_gripper_position != 0.75 do panic("gripper_position")
    _, bad_gripper_position := platform.read_gripper_position(data[:len(data)-1])
    if bad_gripper_position do panic("trunc")
    v_joint_position, ok_joint_position := platform.read_joint_position(data, 1)
    if !ok_joint_position || v_joint_position != -0.25 do panic("joint_position")
    _, bad_joint_position := platform.read_joint_position(data[:len(data)-1], 1)
    if bad_joint_position do panic("trunc")
    _, oob_joint_position := platform.read_joint_position(data, -1)
    if oob_joint_position do panic("oob")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
}
