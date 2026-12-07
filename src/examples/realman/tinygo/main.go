package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/realman/observation"
func check(data []byte) {
    if v, ok := obs.ReadJointError(data, 1); !ok || v != 258 { panic("joint_error") }
    if _, ok := obs.ReadJointError(data[:len(data)-1], 1); ok { panic("trunc") }
    if _, ok := obs.ReadJointError(data, -1); ok { panic("oob") }
    if v, ok := obs.ReadDof(data); !ok || v != 2 { panic("dof") }
    if _, ok := obs.ReadDof(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
    be := []byte{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x01, 0x02,
    0x02,
    }
    check(be)
}
