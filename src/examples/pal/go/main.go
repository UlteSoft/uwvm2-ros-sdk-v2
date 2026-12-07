package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/pal/observation"
func check(data []byte) {
    if v, ok := obs.ReadChargeState(data); !ok || v != 3 { panic("charge_state") }
    if _, ok := obs.ReadChargeState(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadBatteryPercentage(data); !ok || v != 67.5 { panic("battery_percentage") }
    if _, ok := obs.ReadBatteryPercentage(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
}
