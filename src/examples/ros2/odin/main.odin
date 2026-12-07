package main
import "wros:platform"
check :: proc(data: []u8) {
    v_sec, ok_sec := platform.read_sec(data)
    if !ok_sec || v_sec != -2 do panic("sec")
    _, bad_sec := platform.read_sec(data[:len(data)-1])
    if bad_sec do panic("trunc")
    v_nanosec, ok_nanosec := platform.read_nanosec(data)
    if !ok_nanosec || v_nanosec != 300000000 do panic("nanosec")
    _, bad_nanosec := platform.read_nanosec(data[:len(data)-1])
    if bad_nanosec do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
    be := [?]u8{
    0x00, 0x00, 0x00, 0x00, 0xff, 0xff, 0xff, 0xfe, 0x11, 0xe1, 0xa3, 0x00
    }
    check(be[:])
}
