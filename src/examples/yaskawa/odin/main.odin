package main
import "wros:platform"
check :: proc(data: []u8) {
    v_number, ok_number := platform.read_number(data)
    if !ok_number || v_number != 1027 do panic("number")
    _, bad_number := platform.read_number(data[:len(data)-1])
    if bad_number do panic("trunc")
    v_sub_code, ok_sub_code := platform.read_sub_code(data)
    if !ok_sub_code || v_sub_code != -2 do panic("sub_code")
    _, bad_sub_code := platform.read_sub_code(data[:len(data)-1])
    if bad_sub_code do panic("trunc")
    v_datetime_sec, ok_datetime_sec := platform.read_datetime_sec(data)
    if !ok_datetime_sec || v_datetime_sec != -1 do panic("datetime_sec")
    _, bad_datetime_sec := platform.read_datetime_sec(data[:len(data)-1])
    if bad_datetime_sec do panic("trunc")
    v_datetime_nanosec, ok_datetime_nanosec := platform.read_datetime_nanosec(data)
    if !ok_datetime_nanosec || v_datetime_nanosec != 1000 do panic("datetime_nanosec")
    _, bad_datetime_nanosec := platform.read_datetime_nanosec(data[:len(data)-1])
    if bad_datetime_nanosec do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
    be := [?]u8{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x03, 0x00, 0x00, 0x00, 0x06,
    0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0xff, 0xff, 0xff, 0xfe,
    0xff, 0xff, 0xff, 0xff, 0x00, 0x00, 0x03, 0xe8
    }
    check(be[:])
}
