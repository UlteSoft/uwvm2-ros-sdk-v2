package main
import "wros:platform"
check :: proc(data: []u8) {
    v_voltage, ok_voltage := platform.read_voltage(data)
    if !ok_voltage || v_voltage != 48750 do panic("voltage")
    _, bad_voltage := platform.read_voltage(data[:len(data)-1])
    if bad_voltage do panic("trunc")
    v_current, ok_current := platform.read_current(data)
    if !ok_current || v_current != -2100 do panic("current")
    _, bad_current := platform.read_current(data[:len(data)-1])
    if bad_current do panic("trunc")
    v_percentage, ok_percentage := platform.read_percentage(data)
    if !ok_percentage || v_percentage != 65 do panic("percentage")
    _, bad_percentage := platform.read_percentage(data[:len(data)-1])
    if bad_percentage do panic("trunc")
    v_temperatures, ok_temperatures := platform.read_temperatures(data, 1)
    if !ok_temperatures || v_temperatures != -3 do panic("temperatures")
    _, bad_temperatures := platform.read_temperatures(data[:len(data)-1], 1)
    if bad_temperatures do panic("trunc")
    _, oob_temperatures := platform.read_temperatures(data, -1)
    if oob_temperatures do panic("oob")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
}
