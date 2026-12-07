package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/nvidia-groot/observation"
func check(data []byte) {
    if v, ok := obs.ReadEef9d(data, 1); !ok || v != 0.125 { panic("eef_9d") }
    if _, ok := obs.ReadEef9d(data[:len(data)-1], 1); ok { panic("trunc") }
    if _, ok := obs.ReadEef9d(data, -1); ok { panic("oob") }
    if v, ok := obs.ReadGripperPosition(data); !ok || v != 0.75 { panic("gripper_position") }
    if _, ok := obs.ReadGripperPosition(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadJointPosition(data, 1); !ok || v != -0.25 { panic("joint_position") }
    if _, ok := obs.ReadJointPosition(data[:len(data)-1], 1); ok { panic("trunc") }
    if _, ok := obs.ReadJointPosition(data, -1); ok { panic("oob") }
}
func main() {
    check(obs.SampleFrame)
}
