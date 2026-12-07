package main
import "wros:platform"
check :: proc(data: []u8) {
    v_soc, ok_soc := platform.read_soc(data)
    if !ok_soc || v_soc != 85 do panic("soc")
    _, bad_soc := platform.read_soc(data[:len(data)-1])
    if bad_soc do panic("trunc")
    v_current, ok_current := platform.read_current(data)
    if !ok_current || v_current != -1250 do panic("current")
    _, bad_current := platform.read_current(data[:len(data)-1])
    if bad_current do panic("trunc")
    v_cycle, ok_cycle := platform.read_cycle(data)
    if !ok_cycle || v_cycle != 42 do panic("cycle")
    _, bad_cycle := platform.read_cycle(data[:len(data)-1])
    if bad_cycle do panic("trunc")
    v_cell_vol, ok_cell_vol := platform.read_cell_vol(data, 1)
    if !ok_cell_vol || v_cell_vol != 3980 do panic("cell_vol")
    _, bad_cell_vol := platform.read_cell_vol(data[:len(data)-1], 1)
    if bad_cell_vol do panic("trunc")
    _, oob_cell_vol := platform.read_cell_vol(data, -1)
    if oob_cell_vol do panic("oob")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
    be := [?]u8{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x55, 0xff, 0xff, 0xfb, 0x1e,
    0x00, 0x2a, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x0f, 0x8c, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    }
    check(be[:])
}
