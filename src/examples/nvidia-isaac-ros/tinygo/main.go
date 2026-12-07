package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/nvidia-isaac-ros/observation"
func check(data []byte) {
    if v, ok := obs.ReadRank(data); !ok || v != 2 { panic("rank") }
    if _, ok := obs.ReadRank(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadDims(data, 1); !ok || v != 640 { panic("dims") }
    if _, ok := obs.ReadDims(data[:len(data)-1], 1); ok { panic("trunc") }
    if _, ok := obs.ReadDims(data, -1); ok { panic("oob") }
}
func main() {
    check(obs.SampleFrame)
    be := []byte{
    0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x80,
    }
    check(be)
}
