package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/booster/observation"
func check(data []byte) {
    if v, ok := obs.ReadRpy(data, 1); !ok || v != 0.25 { panic("rpy") }
    if _, ok := obs.ReadRpy(data[:len(data)-1], 1); ok { panic("trunc") }
    if _, ok := obs.ReadRpy(data, -1); ok { panic("oob") }
    if v, ok := obs.ReadGyro(data, 1); !ok || v != -1.5 { panic("gyro") }
    if _, ok := obs.ReadGyro(data[:len(data)-1], 1); ok { panic("trunc") }
    if _, ok := obs.ReadGyro(data, -1); ok { panic("oob") }
    if v, ok := obs.ReadAcc(data, 1); !ok || v != 9.75 { panic("acc") }
    if _, ok := obs.ReadAcc(data[:len(data)-1], 1); ok { panic("trunc") }
    if _, ok := obs.ReadAcc(data, -1); ok { panic("oob") }
}
func main() {
    check(obs.SampleFrame)
    be := []byte{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3e, 0x80, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xc0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x41, 0x1c, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00,
    }
    check(be)
}
