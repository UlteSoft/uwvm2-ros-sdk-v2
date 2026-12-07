package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/elephant/observation"
func check(data []byte) {
    if v, ok := obs.ReadStatus(data); !ok || v != true { panic("status") }
    if _, ok := obs.ReadStatus(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadPin1(data); !ok || v != -1 { panic("pin1") }
    if _, ok := obs.ReadPin1(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadPin2(data); !ok || v != 2 { panic("pin2") }
    if _, ok := obs.ReadPin2(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
}
