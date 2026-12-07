package main
import "wros:platform"
check :: proc(data: []u8) {
    v_level, ok_level := platform.read_level(data)
    if !ok_level || v_level != 2 do panic("level")
    _, bad_level := platform.read_level(data[:len(data)-1])
    if bad_level do panic("trunc")
    v_group, ok_group := platform.read_group(data)
    if !ok_group || v_group != 3 do panic("group")
    _, bad_group := platform.read_group(data[:len(data)-1])
    if bad_group do panic("trunc")
    v_index, ok_index := platform.read_index(data)
    if !ok_index || v_index != -7 do panic("index")
    _, bad_index := platform.read_index(data[:len(data)-1])
    if bad_index do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
}
