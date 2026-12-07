package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/boston_dynamics/observation"
func check(data []byte) {
    if v, ok := obs.ReadX(data, 1); !ok || v != -0.5 { panic("x") }
    if _, ok := obs.ReadX(data[:len(data)-1], 1); ok { panic("trunc") }
    if _, ok := obs.ReadX(data, -1); ok { panic("oob") }
    if v, ok := obs.ReadY(data, 1); !ok || v != 1.25 { panic("y") }
    if _, ok := obs.ReadY(data[:len(data)-1], 1); ok { panic("trunc") }
    if _, ok := obs.ReadY(data, -1); ok { panic("oob") }
    if v, ok := obs.ReadZ(data, 1); !ok || v != 0.75 { panic("z") }
    if _, ok := obs.ReadZ(data[:len(data)-1], 1); ok { panic("trunc") }
    if _, ok := obs.ReadZ(data, -1); ok { panic("oob") }
}
func main() {
    check(obs.SampleFrame)
}
