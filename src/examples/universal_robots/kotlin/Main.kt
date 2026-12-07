package example
import u2rosv2.platform.universal_robots.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_status(data, data.size) != 3L) error("status")
    if (Observation.readBits_status(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
    check(byteArrayOf(0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x03.toByte()))
}
