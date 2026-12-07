package example
import u2rosv2.platform.dobot.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_is_enable(data, data.size) != 0L) error("is_enable")
    if (Observation.readBits_is_enable(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_is_connected(data, data.size) != 1L) error("is_connected")
    if (Observation.readBits_is_connected(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
    check(byteArrayOf(0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x01.toByte()))
}
