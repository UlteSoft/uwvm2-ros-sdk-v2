package main
import "wros:platform"
check :: proc(data: []u8) {
    v_timestamp, ok_timestamp := platform.read_timestamp(data)
    if !ok_timestamp || v_timestamp != 4294967302 do panic("timestamp")
    _, bad_timestamp := platform.read_timestamp(data[:len(data)-1])
    if bad_timestamp do panic("trunc")
    v_q, ok_q := platform.read_q(data, 1)
    if !ok_q || v_q != -0.125 do panic("q")
    _, bad_q := platform.read_q(data[:len(data)-1], 1)
    if bad_q do panic("trunc")
    _, oob_q := platform.read_q(data, -1)
    if oob_q do panic("oob")
    v_q_dot, ok_q_dot := platform.read_q_dot(data, 1)
    if !ok_q_dot || v_q_dot != 0.5 do panic("q_dot")
    _, bad_q_dot := platform.read_q_dot(data[:len(data)-1], 1)
    if bad_q_dot do panic("trunc")
    _, oob_q_dot := platform.read_q_dot(data, -1)
    if oob_q_dot do panic("oob")
    v_lf_touch, ok_lf_touch := platform.read_lf_touch(data)
    if !ok_lf_touch || v_lf_touch != 0.25 do panic("lf_touch")
    _, bad_lf_touch := platform.read_lf_touch(data[:len(data)-1])
    if bad_lf_touch do panic("trunc")
    v_rf_touch, ok_rf_touch := platform.read_rf_touch(data)
    if !ok_rf_touch || v_rf_touch != 0.75 do panic("rf_touch")
    _, bad_rf_touch := platform.read_rf_touch(data[:len(data)-1])
    if bad_rf_touch do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
}
