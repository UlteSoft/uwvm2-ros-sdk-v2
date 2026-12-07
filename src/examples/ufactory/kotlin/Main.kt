package example
import u2rosv2.platform.ufactory.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_digital_1(data, data.size) != 1L) error("digital_1")
    if (Observation.readBits_digital_1(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_digital_2(data, data.size) != 0L) error("digital_2")
    if (Observation.readBits_digital_2(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_analog_1(data, data.size) != 1067450368L) error("analog_1")
    if (Observation.readBits_analog_1(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_analog_2(data, data.size) != 1080033280L) error("analog_2")
    if (Observation.readBits_analog_2(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
}
