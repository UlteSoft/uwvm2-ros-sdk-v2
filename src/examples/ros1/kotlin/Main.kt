package example
import u2rosv2.platform.ros1.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_data_sec(data, data.size) != 301L) error("data_sec")
    if (Observation.readBits_data_sec(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_data_nsec(data, data.size) != 750000000L) error("data_nsec")
    if (Observation.readBits_data_nsec(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
}
