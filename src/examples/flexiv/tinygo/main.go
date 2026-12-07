package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/flexiv/observation"
func check(data []byte) {
    if v, ok := obs.ReadPin(data); !ok || v != 6 { panic("pin") }
    if _, ok := obs.ReadPin(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadState(data); !ok || v != true { panic("state") }
    if _, ok := obs.ReadState(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
    be := []byte{
    0x00, 0x00, 0x00, 0x00, 0x06, 0x01,
    }
    check(be)
}
