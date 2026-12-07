package example
import u2rosv2.platform.nvidia_isaac_sim.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_clock_sec(data, data.size) != 5L) error("clock_sec")
    if (Observation.readBits_clock_sec(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_clock_nanosec(data, data.size) != 62500000L) error("clock_nanosec")
    if (Observation.readBits_clock_nanosec(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
    check(byteArrayOf(0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x05.toByte(), 0x03.toByte(), 0xb9.toByte(), 0xac.toByte(), 0xa0.toByte()))
}
