package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/ros2/observation"
func check(data []byte) {
    if v, ok := obs.ReadSec(data); !ok || v != -2 { panic("sec") }
    if _, ok := obs.ReadSec(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadNanosec(data); !ok || v != 300000000 { panic("nanosec") }
    if _, ok := obs.ReadNanosec(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
    be := []byte{
    0x00, 0x00, 0x00, 0x00, 0xff, 0xff, 0xff, 0xfe, 0x11, 0xe1, 0xa3, 0x00,
    }
    check(be)
}
