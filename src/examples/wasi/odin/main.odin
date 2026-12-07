package main
import "wros:platform"
check :: proc(data: []u8) {
    v_fs_filetype, ok_fs_filetype := platform.read_fs_filetype(data)
    if !ok_fs_filetype || v_fs_filetype != 4 do panic("fs_filetype")
    _, bad_fs_filetype := platform.read_fs_filetype(data[:len(data)-1])
    if bad_fs_filetype do panic("trunc")
    v_fs_flags, ok_fs_flags := platform.read_fs_flags(data)
    if !ok_fs_flags || v_fs_flags != 1 do panic("fs_flags")
    _, bad_fs_flags := platform.read_fs_flags(data[:len(data)-1])
    if bad_fs_flags do panic("trunc")
    v_fs_rights_base, ok_fs_rights_base := platform.read_fs_rights_base(data)
    if !ok_fs_rights_base || v_fs_rights_base != 66 do panic("fs_rights_base")
    _, bad_fs_rights_base := platform.read_fs_rights_base(data[:len(data)-1])
    if bad_fs_rights_base do panic("trunc")
    v_fs_rights_inheriting, ok_fs_rights_inheriting := platform.read_fs_rights_inheriting(data)
    if !ok_fs_rights_inheriting || v_fs_rights_inheriting != 4294967297 do panic("fs_rights_inheriting")
    _, bad_fs_rights_inheriting := platform.read_fs_rights_inheriting(data[:len(data)-1])
    if bad_fs_rights_inheriting do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
}
