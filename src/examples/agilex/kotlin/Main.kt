package example
import u2rosv2.platform.agilex.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_soc(data, data.size) != 4634872519633928192L) error("soc")
    if (Observation.readBits_soc(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_battery_voltage(data, data.size) != 4631987401122643968L) error("battery_voltage")
    if (Observation.readBits_battery_voltage(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_battery_current(data, data.size) != -4613937818241073152L) error("battery_current")
    if (Observation.readBits_battery_current(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_alarm_status_1(data, data.size) != 2L) error("alarm_status_1")
    if (Observation.readBits_alarm_status_1(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
}
