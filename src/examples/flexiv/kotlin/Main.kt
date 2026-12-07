package example
import u2rosv2.platform.flexiv.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_pin(data, data.size) != 6L) error("pin")
    if (Observation.readBits_pin(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_state(data, data.size) != 1L) error("state")
    if (Observation.readBits_state(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
    check(byteArrayOf(0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x06.toByte(), 0x01.toByte()))
}
