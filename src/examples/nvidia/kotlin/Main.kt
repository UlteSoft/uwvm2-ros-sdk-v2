package example
import u2rosv2.platform.nvidia.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_left_ticks(data, data.size) != 305419896L) error("left_ticks")
    if (Observation.readBits_left_ticks(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_right_ticks(data, data.size) != 7654321L) error("right_ticks")
    if (Observation.readBits_right_ticks(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_encoder_timestamp(data, data.size) != 4294967301L) error("encoder_timestamp")
    if (Observation.readBits_encoder_timestamp(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
    check(byteArrayOf(0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x06.toByte(), 0x66.toByte(), 0x72.toByte(), 0x61.toByte(), 0x6d.toByte(), 0x65.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x12.toByte(), 0x34.toByte(), 0x56.toByte(), 0x78.toByte(), 0x00.toByte(), 0x74.toByte(), 0xcb.toByte(), 0xb1.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x01.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x05.toByte()))
}
