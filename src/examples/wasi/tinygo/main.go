package main
import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/wasi/observation"
func check(data []byte) {
    if v, ok := obs.ReadFsFiletype(data); !ok || v != 4 { panic("fs_filetype") }
    if _, ok := obs.ReadFsFiletype(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadFsFlags(data); !ok || v != 1 { panic("fs_flags") }
    if _, ok := obs.ReadFsFlags(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadFsRightsBase(data); !ok || v != 66 { panic("fs_rights_base") }
    if _, ok := obs.ReadFsRightsBase(data[:len(data)-1]); ok { panic("trunc") }
    if v, ok := obs.ReadFsRightsInheriting(data); !ok || v != 4294967297 { panic("fs_rights_inheriting") }
    if _, ok := obs.ReadFsRightsInheriting(data[:len(data)-1]); ok { panic("trunc") }
}
func main() {
    check(obs.SampleFrame)
}
