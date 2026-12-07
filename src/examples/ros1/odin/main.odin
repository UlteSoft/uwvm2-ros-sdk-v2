package main
import "wros:platform"
check :: proc(data: []u8) {
    v_data_sec, ok_data_sec := platform.read_data_sec(data)
    if !ok_data_sec || v_data_sec != 301 do panic("data_sec")
    _, bad_data_sec := platform.read_data_sec(data[:len(data)-1])
    if bad_data_sec do panic("trunc")
    v_data_nsec, ok_data_nsec := platform.read_data_nsec(data)
    if !ok_data_nsec || v_data_nsec != 750000000 do panic("data_nsec")
    _, bad_data_nsec := platform.read_data_nsec(data[:len(data)-1])
    if bad_data_nsec do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
}
