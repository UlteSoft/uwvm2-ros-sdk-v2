package main
import "wros:platform"
check :: proc(data: []u8) {
    v_temps, ok_temps := platform.read_temps(data, 1)
    if !ok_temps || v_temps != 41 do panic("temps")
    _, bad_temps := platform.read_temps(data[:len(data)-1], 1)
    if bad_temps do panic("trunc")
    _, oob_temps := platform.read_temps(data, -1)
    if oob_temps do panic("oob")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
}
