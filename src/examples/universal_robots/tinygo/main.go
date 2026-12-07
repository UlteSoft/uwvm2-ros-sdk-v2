package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/universal_robots/observation"
func check(data []byte) {
    if v, ok := obs.ReadStatus(data); !ok || v != 3 { panic("status") }
    if _, ok := obs.ReadStatus(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
    be := []byte{
    0x00, 0x00, 0x00, 0x00, 0x03,
    }
    check(be)
}
