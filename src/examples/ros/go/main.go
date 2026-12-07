package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/ros/observation"
func check(data []byte) {
    if v, ok := obs.ReadX(data); !ok || v != 0.5 { panic("x") }
    if _, ok := obs.ReadX(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadY(data); !ok || v != -0.5 { panic("y") }
    if _, ok := obs.ReadY(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadZ(data); !ok || v != 0.5 { panic("z") }
    if _, ok := obs.ReadZ(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadW(data); !ok || v != 0.5 { panic("w") }
    if _, ok := obs.ReadW(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
    be := []byte{
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbf, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    }
    check(be)
    check(obs.SampleFrame[4:])
}
