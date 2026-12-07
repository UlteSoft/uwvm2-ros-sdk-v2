package example
import u2rosv2.platform.fanuc.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_force_x(data, data.size) != 3223322624L) error("force_x")
    if (Observation.readBits_force_x(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_force_z(data, data.size) != 1090781184L) error("force_z")
    if (Observation.readBits_force_z(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_moment_z(data, data.size) != 3187671040L) error("moment_z")
    if (Observation.readBits_moment_z(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_fs_type(data, data.size) != 2L) error("fs_type")
    if (Observation.readBits_fs_type(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
    check(byteArrayOf(0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0xc0.toByte(), 0x20.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x41.toByte(), 0x04.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0xbe.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x02.toByte()))
}
