package example
import u2rosv2.platform.booster.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_rpy(data, data.size, 1) != 1048576000L) error("rpy")
    if (Observation.readBits_rpy(data, data.size - 1, 1) != null) error("trunc")
    if (Observation.readBits_gyro(data, data.size, 1) != 3217031168L) error("gyro")
    if (Observation.readBits_gyro(data, data.size - 1, 1) != null) error("trunc")
    if (Observation.readBits_acc(data, data.size, 1) != 1092354048L) error("acc")
    if (Observation.readBits_acc(data, data.size - 1, 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
    check(byteArrayOf(0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x3e.toByte(), 0x80.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0xbf.toByte(), 0xc0.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x41.toByte(), 0x1c.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte()))
}
