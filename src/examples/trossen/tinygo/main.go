package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/trossen/observation"
func check(data []byte) {
    if v, ok := obs.ReadTemps(data, 1); !ok || v != 41 { panic("temps") }
    if _, ok := obs.ReadTemps(data[:len(data)-1], 1); ok { panic("trunc") }
    if _, ok := obs.ReadTemps(data, -1); ok { panic("oob") }
}
func main() {
    check(obs.SampleFrame)
}
