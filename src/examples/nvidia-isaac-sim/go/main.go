package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/nvidia-isaac-sim/observation"
func check(data []byte) {
    if v, ok := obs.ReadClockSec(data); !ok || v != 5 { panic("clock_sec") }
    if _, ok := obs.ReadClockSec(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadClockNanosec(data); !ok || v != 62500000 { panic("clock_nanosec") }
    if _, ok := obs.ReadClockNanosec(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
    be := []byte{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x05, 0x03, 0xb9, 0xac, 0xa0,
    }
    check(be)
}
