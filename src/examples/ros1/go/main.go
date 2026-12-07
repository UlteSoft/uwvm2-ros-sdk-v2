package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/ros1/observation"
func check(data []byte) {
    if v, ok := obs.ReadDataSec(data); !ok || v != 301 { panic("data_sec") }
    if _, ok := obs.ReadDataSec(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadDataNsec(data); !ok || v != 750000000 { panic("data_nsec") }
    if _, ok := obs.ReadDataNsec(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
}
