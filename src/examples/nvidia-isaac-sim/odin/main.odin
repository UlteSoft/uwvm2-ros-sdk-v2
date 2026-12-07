package main
import "wros:platform"
check :: proc(data: []u8) {
    v_clock_sec, ok_clock_sec := platform.read_clock_sec(data)
    if !ok_clock_sec || v_clock_sec != 5 do panic("clock_sec")
    _, bad_clock_sec := platform.read_clock_sec(data[:len(data)-1])
    if bad_clock_sec do panic("trunc")
    v_clock_nanosec, ok_clock_nanosec := platform.read_clock_nanosec(data)
    if !ok_clock_nanosec || v_clock_nanosec != 62500000 do panic("clock_nanosec")
    _, bad_clock_nanosec := platform.read_clock_nanosec(data[:len(data)-1])
    if bad_clock_nanosec do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
    be := [?]u8{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x05, 0x03, 0xb9, 0xac, 0xa0
    }
    check(be[:])
}
