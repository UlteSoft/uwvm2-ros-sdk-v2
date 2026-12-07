package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/nvidia/observation"
func check(data []byte) {
    if v, ok := obs.ReadLeftTicks(data); !ok || v != 305419896 { panic("left_ticks") }
    if _, ok := obs.ReadLeftTicks(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadRightTicks(data); !ok || v != 7654321 { panic("right_ticks") }
    if _, ok := obs.ReadRightTicks(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadEncoderTimestamp(data); !ok || v != 4294967301 { panic("encoder_timestamp") }
    if _, ok := obs.ReadEncoderTimestamp(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
    be := []byte{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x12, 0x34, 0x56, 0x78, 0x00, 0x74, 0xcb, 0xb1, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x05,
    }
    check(be)
}
