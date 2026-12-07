package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/ufactory/observation"
func check(data []byte) {
    if v, ok := obs.ReadDigital1(data); !ok || v != 1 { panic("digital_1") }
    if _, ok := obs.ReadDigital1(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadDigital2(data); !ok || v != 0 { panic("digital_2") }
    if _, ok := obs.ReadDigital2(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadAnalog1(data); !ok || v != 1.25 { panic("analog_1") }
    if _, ok := obs.ReadAnalog1(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadAnalog2(data); !ok || v != 3.5 { panic("analog_2") }
    if _, ok := obs.ReadAnalog2(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
}
