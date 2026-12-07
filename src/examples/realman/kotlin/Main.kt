package example
import u2rosv2.platform.realman.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_joint_error(data, data.size, 1) != 258L) error("joint_error")
    if (Observation.readBits_joint_error(data, data.size - 1, 1) != null) error("trunc")
    if (Observation.readBits_dof(data, data.size) != 2L) error("dof")
    if (Observation.readBits_dof(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
    check(byteArrayOf(0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x02.toByte(), 0x00.toByte(), 0x00.toByte(), 0x01.toByte(), 0x02.toByte(), 0x02.toByte()))
}
