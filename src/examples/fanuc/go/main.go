package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/fanuc/observation"
func check(data []byte) {
    if v, ok := obs.ReadForceX(data); !ok || v != -2.5 { panic("force_x") }
    if _, ok := obs.ReadForceX(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadForceZ(data); !ok || v != 8.25 { panic("force_z") }
    if _, ok := obs.ReadForceZ(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadMomentZ(data); !ok || v != -0.125 { panic("moment_z") }
    if _, ok := obs.ReadMomentZ(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadFsType(data); !ok || v != 2 { panic("fs_type") }
    if _, ok := obs.ReadFsType(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
    be := []byte{
    0x00, 0x00, 0x00, 0x00, 0xc0, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x41, 0x04, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbe, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02,
    }
    check(be)
}
