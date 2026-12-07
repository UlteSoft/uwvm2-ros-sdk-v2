package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/dobot/observation"
func check(data []byte) {
    if v, ok := obs.ReadIsEnable(data); !ok || v != false { panic("is_enable") }
    if _, ok := obs.ReadIsEnable(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadIsConnected(data); !ok || v != true { panic("is_connected") }
    if _, ok := obs.ReadIsConnected(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
    be := []byte{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x01,
    }
    check(be)
}
