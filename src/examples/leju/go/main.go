package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/leju/observation"
func check(data []byte) {
    if v, ok := obs.ReadVoltage(data); !ok || v != 48750 { panic("voltage") }
    if _, ok := obs.ReadVoltage(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadCurrent(data); !ok || v != -2100 { panic("current") }
    if _, ok := obs.ReadCurrent(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadPercentage(data); !ok || v != 65 { panic("percentage") }
    if _, ok := obs.ReadPercentage(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadTemperatures(data, 1); !ok || v != -3 { panic("temperatures") }
    if _, ok := obs.ReadTemperatures(data[:len(data)-1], 1); ok { panic("trunc") }
    if _, ok := obs.ReadTemperatures(data, -1); ok { panic("oob") }
}
func main() {
    check(obs.SampleFrame)
}
