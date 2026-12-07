package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/fourier/observation"
func check(data []byte) {
    if v, ok := obs.ReadTimestamp(data); !ok || v != 4294967302 { panic("timestamp") }
    if _, ok := obs.ReadTimestamp(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadQ(data, 1); !ok || v != -0.125 { panic("q") }
    if _, ok := obs.ReadQ(data[:len(data)-1], 1); ok { panic("trunc") }
    if _, ok := obs.ReadQ(data, -1); ok { panic("oob") }
    if v, ok := obs.ReadQDot(data, 1); !ok || v != 0.5 { panic("q_dot") }
    if _, ok := obs.ReadQDot(data[:len(data)-1], 1); ok { panic("trunc") }
    if _, ok := obs.ReadQDot(data, -1); ok { panic("oob") }
    if v, ok := obs.ReadLfTouch(data); !ok || v != 0.25 { panic("lf_touch") }
    if _, ok := obs.ReadLfTouch(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadRfTouch(data); !ok || v != 0.75 { panic("rf_touch") }
    if _, ok := obs.ReadRfTouch(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
}
