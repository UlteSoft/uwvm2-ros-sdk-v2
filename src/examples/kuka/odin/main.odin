package main
import "wros:platform"
check :: proc(data: []u8) {
    v_cycle_time, ok_cycle_time := platform.read_cycle_time(data)
    if !ok_cycle_time || v_cycle_time != 2 do panic("cycle_time")
    _, bad_cycle_time := platform.read_cycle_time(data[:len(data)-1])
    if bad_cycle_time do panic("trunc")
    v_drives_powered, ok_drives_powered := platform.read_drives_powered(data)
    if !ok_drives_powered || v_drives_powered != true do panic("drives_powered")
    _, bad_drives_powered := platform.read_drives_powered(data[:len(data)-1])
    if bad_drives_powered do panic("trunc")
    v_guard_stop, ok_guard_stop := platform.read_guard_stop(data)
    if !ok_guard_stop || v_guard_stop != false do panic("guard_stop")
    _, bad_guard_stop := platform.read_guard_stop(data[:len(data)-1])
    if bad_guard_stop do panic("trunc")
    v_operation_mode, ok_operation_mode := platform.read_operation_mode(data)
    if !ok_operation_mode || v_operation_mode != 3 do panic("operation_mode")
    _, bad_operation_mode := platform.read_operation_mode(data[:len(data)-1])
    if bad_operation_mode do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
    be := [?]u8{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x01, 0x00, 0x00, 0x00, 0x00, 0x03,
    0x00
    }
    check(be[:])
}
