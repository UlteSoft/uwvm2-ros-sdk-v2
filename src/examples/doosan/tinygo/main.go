package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/doosan/observation"
func check(data []byte) {
    if v, ok := obs.ReadLevel(data); !ok || v != 2 { panic("level") }
    if _, ok := obs.ReadLevel(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadGroup(data); !ok || v != 3 { panic("group") }
    if _, ok := obs.ReadGroup(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadIndex(data); !ok || v != -7 { panic("index") }
    if _, ok := obs.ReadIndex(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
}
