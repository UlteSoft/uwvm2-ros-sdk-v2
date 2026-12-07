package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/deep_robotics/observation"
func check(data []byte) {
    if v, ok := obs.ReadRoll(data); !ok || v != 0.25 { panic("roll") }
    if _, ok := obs.ReadRoll(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadYaw(data); !ok || v != -0.75 { panic("yaw") }
    if _, ok := obs.ReadYaw(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadOmegaZ(data); !ok || v != 1.5 { panic("omega_z") }
    if _, ok := obs.ReadOmegaZ(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadAccZ(data); !ok || v != 9.5 { panic("acc_z") }
    if _, ok := obs.ReadAccZ(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
    be := []byte{
    0x00, 0x00, 0x00, 0x00, 0x3e, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbf, 0x40, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x41, 0x18, 0x00, 0x00,
    }
    check(be)
}
