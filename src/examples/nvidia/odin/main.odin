package main
import "wros:platform"
check :: proc(data: []u8) {
    v_left_ticks, ok_left_ticks := platform.read_left_ticks(data)
    if !ok_left_ticks || v_left_ticks != 305419896 do panic("left_ticks")
    _, bad_left_ticks := platform.read_left_ticks(data[:len(data)-1])
    if bad_left_ticks do panic("trunc")
    v_right_ticks, ok_right_ticks := platform.read_right_ticks(data)
    if !ok_right_ticks || v_right_ticks != 7654321 do panic("right_ticks")
    _, bad_right_ticks := platform.read_right_ticks(data[:len(data)-1])
    if bad_right_ticks do panic("trunc")
    v_encoder_timestamp, ok_encoder_timestamp := platform.read_encoder_timestamp(data)
    if !ok_encoder_timestamp || v_encoder_timestamp != 4294967301 do panic("encoder_timestamp")
    _, bad_encoder_timestamp := platform.read_encoder_timestamp(data[:len(data)-1])
    if bad_encoder_timestamp do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
    be := [?]u8{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x12, 0x34, 0x56, 0x78, 0x00, 0x74, 0xcb, 0xb1, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x05
    }
    check(be[:])
}
