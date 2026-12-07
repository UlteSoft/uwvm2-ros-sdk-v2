package example
import u2rosv2.platform.agibot.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_position(data, data.size) != 4602678819172646912L) error("position")
    if (Observation.readBits_position(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_velocity(data, data.size) != -4625196817309499392L) error("velocity")
    if (Observation.readBits_velocity(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_effort(data, data.size) != 4610560118520545280L) error("effort")
    if (Observation.readBits_effort(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_error_code(data, data.size) != 257L) error("error_code")
    if (Observation.readBits_error_code(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
    check(byteArrayOf(0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x06.toByte(), 0x66.toByte(), 0x72.toByte(), 0x61.toByte(), 0x6d.toByte(), 0x65.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x3f.toByte(), 0xe0.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0xbf.toByte(), 0xd0.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x3f.toByte(), 0xfc.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x01.toByte(), 0x01.toByte()))
}
