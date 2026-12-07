package example
import u2rosv2.platform.ros.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_x(data, data.size) != 4602678819172646912L) error("x")
    if (Observation.readBits_x(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_y(data, data.size) != -4620693217682128896L) error("y")
    if (Observation.readBits_y(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_z(data, data.size) != 4602678819172646912L) error("z")
    if (Observation.readBits_z(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_w(data, data.size) != 4602678819172646912L) error("w")
    if (Observation.readBits_w(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
    check(byteArrayOf(0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x3f.toByte(), 0xe0.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0xbf.toByte(), 0xe0.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x3f.toByte(), 0xe0.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x3f.toByte(), 0xe0.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte()))
}
