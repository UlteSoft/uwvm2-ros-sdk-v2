package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/agilex/observation"
func check(data []byte) {
    if v, ok := obs.ReadSoc(data); !ok || v != 73.5 { panic("soc") }
    if _, ok := obs.ReadSoc(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadBatteryVoltage(data); !ok || v != 48.25 { panic("battery_voltage") }
    if _, ok := obs.ReadBatteryVoltage(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadBatteryCurrent(data); !ok || v != -1.5 { panic("battery_current") }
    if _, ok := obs.ReadBatteryCurrent(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadAlarmStatus1(data); !ok || v != 2 { panic("alarm_status_1") }
    if _, ok := obs.ReadAlarmStatus1(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
}
