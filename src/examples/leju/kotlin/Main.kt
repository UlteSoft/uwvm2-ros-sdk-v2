package example
import u2rosv2.platform.leju.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_voltage(data, data.size) != 48750L) error("voltage")
    if (Observation.readBits_voltage(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_current(data, data.size) != 4294965196L) error("current")
    if (Observation.readBits_current(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_percentage(data, data.size) != 65L) error("percentage")
    if (Observation.readBits_percentage(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_temperatures(data, data.size, 1) != 65533L) error("temperatures")
    if (Observation.readBits_temperatures(data, data.size - 1, 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
}
