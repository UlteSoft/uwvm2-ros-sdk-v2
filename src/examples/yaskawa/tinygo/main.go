package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/yaskawa/observation"
func check(data []byte) {
    if v, ok := obs.ReadNumber(data); !ok || v != 1027 { panic("number") }
    if _, ok := obs.ReadNumber(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadSubCode(data); !ok || v != -2 { panic("sub_code") }
    if _, ok := obs.ReadSubCode(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadDatetimeSec(data); !ok || v != -1 { panic("datetime_sec") }
    if _, ok := obs.ReadDatetimeSec(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadDatetimeNanosec(data); !ok || v != 1000 { panic("datetime_nanosec") }
    if _, ok := obs.ReadDatetimeNanosec(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
    be := []byte{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x03, 0x00, 0x00, 0x00, 0x06,
    0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0xff, 0xff, 0xff, 0xfe,
    0xff, 0xff, 0xff, 0xff, 0x00, 0x00, 0x03, 0xe8,
    }
    check(be)
}
