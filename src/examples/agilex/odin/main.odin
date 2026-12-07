package main
import "wros:platform"
check :: proc(data: []u8) {
    v_soc, ok_soc := platform.read_soc(data)
    if !ok_soc || v_soc != 73.5 do panic("soc")
    _, bad_soc := platform.read_soc(data[:len(data)-1])
    if bad_soc do panic("trunc")
    v_battery_voltage, ok_battery_voltage := platform.read_battery_voltage(data)
    if !ok_battery_voltage || v_battery_voltage != 48.25 do panic("battery_voltage")
    _, bad_battery_voltage := platform.read_battery_voltage(data[:len(data)-1])
    if bad_battery_voltage do panic("trunc")
    v_battery_current, ok_battery_current := platform.read_battery_current(data)
    if !ok_battery_current || v_battery_current != -1.5 do panic("battery_current")
    _, bad_battery_current := platform.read_battery_current(data[:len(data)-1])
    if bad_battery_current do panic("trunc")
    v_alarm_status_1, ok_alarm_status_1 := platform.read_alarm_status_1(data)
    if !ok_alarm_status_1 || v_alarm_status_1 != 2 do panic("alarm_status_1")
    _, bad_alarm_status_1 := platform.read_alarm_status_1(data[:len(data)-1])
    if bad_alarm_status_1 do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
}
