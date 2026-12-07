package example
import u2rosv2.platform.franka.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_position(data, data.size, 1) != -4616189618054758400L) error("position")
    if (Observation.readBits_position(data, data.size - 1, 1) != null) error("trunc")
    if (Observation.readBits_desired_position(data, data.size, 1) != 4607182418800017408L) error("desired_position")
    if (Observation.readBits_desired_position(data, data.size - 1, 1) != null) error("trunc")
    if (Observation.readBits_commanded_position(data, data.size, 1) != -4616189618054758400L) error("commanded_position")
    if (Observation.readBits_commanded_position(data, data.size - 1, 1) != null) error("trunc")
    if (Observation.readBits_commanded_velocity(data, data.size, 1) != -4634204016564240384L) error("commanded_velocity")
    if (Observation.readBits_commanded_velocity(data, data.size - 1, 1) != null) error("trunc")
    if (Observation.readBits_commanded_acceleration(data, data.size, 1) != -4625196817309499392L) error("commanded_acceleration")
    if (Observation.readBits_commanded_acceleration(data, data.size - 1, 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
    check(byteArrayOf(0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x3f.toByte(), 0xf2.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0xbf.toByte(), 0xf0.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0xbf.toByte(), 0xe8.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x3f.toByte(), 0xf0.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x3f.toByte(), 0xd0.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0xbf.toByte(), 0xf0.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x3f.toByte(), 0xa0.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0xbf.toByte(), 0xb0.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x3f.toByte(), 0xc0.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0xbf.toByte(), 0xd0.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte()))
}
