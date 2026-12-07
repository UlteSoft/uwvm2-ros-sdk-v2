package main
import "wros:platform"
check :: proc(data: []u8) {
    v_ax, ok_ax := platform.read_ax(data)
    if !ok_ax || v_ax != 0.5 do panic("ax")
    _, bad_ax := platform.read_ax(data[:len(data)-1])
    if bad_ax do panic("trunc")
    v_az, ok_az := platform.read_az(data)
    if !ok_az || v_az != 9.5 do panic("az")
    _, bad_az := platform.read_az(data[:len(data)-1])
    if bad_az do panic("trunc")
    v_a0, ok_a0 := platform.read_a0(data)
    if !ok_a0 || v_a0 != -120 do panic("a0")
    _, bad_a0 := platform.read_a0(data[:len(data)-1])
    if bad_a0 do panic("trunc")
    v_single_tap_count, ok_single_tap_count := platform.read_single_tap_count(data)
    if !ok_single_tap_count || v_single_tap_count != 513 do panic("single_tap_count")
    _, bad_single_tap_count := platform.read_single_tap_count(data[:len(data)-1])
    if bad_single_tap_count do panic("trunc")
    v_timestamp, ok_timestamp := platform.read_timestamp(data)
    if !ok_timestamp || v_timestamp != 305419896 do panic("timestamp")
    _, bad_timestamp := platform.read_timestamp(data[:len(data)-1])
    if bad_timestamp do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
}
