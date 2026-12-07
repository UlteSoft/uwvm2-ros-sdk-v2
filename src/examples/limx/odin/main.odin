package main
import "wros:platform"
check :: proc(data: []u8) {
    v_estimate_height, ok_estimate_height := platform.read_estimate_height(data)
    if !ok_estimate_height || v_estimate_height != 0.625 do panic("estimate_height")
    _, bad_estimate_height := platform.read_estimate_height(data[:len(data)-1])
    if bad_estimate_height do panic("trunc")
    v_header_seq, ok_header_seq := platform.read_header_seq(data)
    if !ok_header_seq || v_header_seq != 524 do panic("header_seq")
    _, bad_header_seq := platform.read_header_seq(data[:len(data)-1])
    if bad_header_seq do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
}
