package example
import u2rosv2.platform.pal.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_charge_state(data, data.size) != 3L) error("charge_state")
    if (Observation.readBits_charge_state(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_battery_percentage(data, data.size) != 1116143616L) error("battery_percentage")
    if (Observation.readBits_battery_percentage(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
}
