package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/agibot/observation"
func check(data []byte) {
    if v, ok := obs.ReadPosition(data); !ok || v != 0.5 { panic("position") }
    if _, ok := obs.ReadPosition(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadVelocity(data); !ok || v != -0.25 { panic("velocity") }
    if _, ok := obs.ReadVelocity(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadEffort(data); !ok || v != 1.75 { panic("effort") }
    if _, ok := obs.ReadEffort(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadErrorCode(data); !ok || v != 257 { panic("error_code") }
    if _, ok := obs.ReadErrorCode(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
    be := []byte{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d,
    0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xbf, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xfc, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x01,
    }
    check(be)
}
