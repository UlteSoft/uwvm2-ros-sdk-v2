package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/robotis/observation"
func check(data []byte) {
    if v, ok := obs.ReadBumper(data); !ok || v != 3 { panic("bumper") }
    if _, ok := obs.ReadBumper(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadLeftEncoder(data); !ok || v != -105 { panic("left_encoder") }
    if _, ok := obs.ReadLeftEncoder(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadRightEncoder(data); !ok || v != 300 { panic("right_encoder") }
    if _, ok := obs.ReadRightEncoder(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadBattery(data); !ok || v != 12.25 { panic("battery") }
    if _, ok := obs.ReadBattery(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
}
