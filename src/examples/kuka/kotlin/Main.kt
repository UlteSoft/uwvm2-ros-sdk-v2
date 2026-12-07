package example
import u2rosv2.platform.kuka.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_cycle_time(data, data.size) != 2L) error("cycle_time")
    if (Observation.readBits_cycle_time(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_drives_powered(data, data.size) != 1L) error("drives_powered")
    if (Observation.readBits_drives_powered(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_guard_stop(data, data.size) != 0L) error("guard_stop")
    if (Observation.readBits_guard_stop(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_operation_mode(data, data.size) != 3L) error("operation_mode")
    if (Observation.readBits_operation_mode(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
    check(byteArrayOf(0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x02.toByte(), 0x01.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x03.toByte(), 0x00.toByte()))
}
