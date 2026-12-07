package example
import u2rosv2.platform.yaskawa.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_number(data, data.size) != 1027L) error("number")
    if (Observation.readBits_number(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_sub_code(data, data.size) != 4294967294L) error("sub_code")
    if (Observation.readBits_sub_code(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_datetime_sec(data, data.size) != 4294967295L) error("datetime_sec")
    if (Observation.readBits_datetime_sec(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_datetime_nanosec(data, data.size) != 1000L) error("datetime_nanosec")
    if (Observation.readBits_datetime_nanosec(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
    check(byteArrayOf(0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x04.toByte(), 0x03.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x06.toByte(), 0x66.toByte(), 0x72.toByte(), 0x61.toByte(), 0x6d.toByte(), 0x65.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0xff.toByte(), 0xff.toByte(), 0xff.toByte(), 0xfe.toByte(), 0xff.toByte(), 0xff.toByte(), 0xff.toByte(), 0xff.toByte(), 0x00.toByte(), 0x00.toByte(), 0x03.toByte(), 0xe8.toByte()))
}
