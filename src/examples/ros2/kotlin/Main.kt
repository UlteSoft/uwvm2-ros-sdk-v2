package example
import u2rosv2.platform.ros2.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_sec(data, data.size) != 4294967294L) error("sec")
    if (Observation.readBits_sec(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_nanosec(data, data.size) != 300000000L) error("nanosec")
    if (Observation.readBits_nanosec(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
    check(byteArrayOf(0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0xff.toByte(), 0xff.toByte(), 0xff.toByte(), 0xfe.toByte(), 0x11.toByte(), 0xe1.toByte(), 0xa3.toByte(), 0x00.toByte()))
}
