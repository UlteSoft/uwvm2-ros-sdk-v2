package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/limx/observation"
func check(data []byte) {
    if v, ok := obs.ReadEstimateHeight(data); !ok || v != 0.625 { panic("estimate_height") }
    if _, ok := obs.ReadEstimateHeight(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadHeaderSeq(data); !ok || v != 524 { panic("header_seq") }
    if _, ok := obs.ReadHeaderSeq(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
}
