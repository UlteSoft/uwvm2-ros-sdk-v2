package main
import "wros:platform"
check :: proc(data: []u8) {
    v_charge_state, ok_charge_state := platform.read_charge_state(data)
    if !ok_charge_state || v_charge_state != 3 do panic("charge_state")
    _, bad_charge_state := platform.read_charge_state(data[:len(data)-1])
    if bad_charge_state do panic("trunc")
    v_battery_percentage, ok_battery_percentage := platform.read_battery_percentage(data)
    if !ok_battery_percentage || v_battery_percentage != 67.5 do panic("battery_percentage")
    _, bad_battery_percentage := platform.read_battery_percentage(data[:len(data)-1])
    if bad_battery_percentage do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
}
