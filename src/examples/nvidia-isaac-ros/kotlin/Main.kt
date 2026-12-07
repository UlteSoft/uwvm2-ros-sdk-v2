package example
import u2rosv2.platform.nvidia_isaac_ros.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_rank(data, data.size) != 2L) error("rank")
    if (Observation.readBits_rank(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_dims(data, data.size, 1) != 640L) error("dims")
    if (Observation.readBits_dims(data, data.size - 1, 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
    check(byteArrayOf(0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x02.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x02.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x02.toByte(), 0x80.toByte()))
}
