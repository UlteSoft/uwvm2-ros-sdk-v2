package example
import u2rosv2.platform.elephant.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_status(data, data.size) != 1L) error("status")
    if (Observation.readBits_status(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_pin1(data, data.size) != 255L) error("pin1")
    if (Observation.readBits_pin1(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_pin2(data, data.size) != 2L) error("pin2")
    if (Observation.readBits_pin2(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
}
