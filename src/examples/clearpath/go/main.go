package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/clearpath/observation"
func check(data []byte) {
    if v, ok := obs.ReadState(data); !ok || v != 3 { panic("state") }
    if _, ok := obs.ReadState(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
}
