package example
import u2rosv2.platform.kinova.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_feedback_id_identifier(data, data.size) != 1234L) error("feedback_id_identifier")
    if (Observation.readBits_feedback_id_identifier(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_jitter_comm(data, data.size) != 150L) error("jitter_comm")
    if (Observation.readBits_jitter_comm(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_voltage(data, data.size) != 1111359488L) error("voltage")
    if (Observation.readBits_voltage(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_temperature_motor(data, data.size) != 1109983232L) error("temperature_motor")
    if (Observation.readBits_temperature_motor(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
}
