package main
import "wros:platform"
check :: proc(data: []u8) {
    v_rank, ok_rank := platform.read_rank(data)
    if !ok_rank || v_rank != 2 do panic("rank")
    _, bad_rank := platform.read_rank(data[:len(data)-1])
    if bad_rank do panic("trunc")
    v_dims, ok_dims := platform.read_dims(data, 1)
    if !ok_dims || v_dims != 640 do panic("dims")
    _, bad_dims := platform.read_dims(data[:len(data)-1], 1)
    if bad_dims do panic("trunc")
    _, oob_dims := platform.read_dims(data, -1)
    if oob_dims do panic("oob")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
    be := [?]u8{
    0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x80
    }
    check(be[:])
}
