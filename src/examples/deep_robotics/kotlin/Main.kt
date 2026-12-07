package example
import u2rosv2.platform.deep_robotics.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_roll(data, data.size) != 1048576000L) error("roll")
    if (Observation.readBits_roll(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_yaw(data, data.size) != 3208642560L) error("yaw")
    if (Observation.readBits_yaw(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_omega_z(data, data.size) != 1069547520L) error("omega_z")
    if (Observation.readBits_omega_z(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_acc_z(data, data.size) != 1092091904L) error("acc_z")
    if (Observation.readBits_acc_z(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
    check(byteArrayOf(0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x3e.toByte(), 0x80.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0xbf.toByte(), 0x40.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x3f.toByte(), 0xc0.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x41.toByte(), 0x18.toByte(), 0x00.toByte(), 0x00.toByte()))
}
