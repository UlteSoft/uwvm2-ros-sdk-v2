package example
import u2rosv2.platform.wasi.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_fs_filetype(data, data.size) != 4L) error("fs_filetype")
    if (Observation.readBits_fs_filetype(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_fs_flags(data, data.size) != 1L) error("fs_flags")
    if (Observation.readBits_fs_flags(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_fs_rights_base(data, data.size) != 66L) error("fs_rights_base")
    if (Observation.readBits_fs_rights_base(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_fs_rights_inheriting(data, data.size) != 4294967297L) error("fs_rights_inheriting")
    if (Observation.readBits_fs_rights_inheriting(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
}
