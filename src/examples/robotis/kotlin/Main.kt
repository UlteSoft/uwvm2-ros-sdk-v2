package example
import u2rosv2.platform.robotis.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_bumper(data, data.size) != 3L) error("bumper")
    if (Observation.readBits_bumper(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_left_encoder(data, data.size) != 4294967191L) error("left_encoder")
    if (Observation.readBits_left_encoder(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_right_encoder(data, data.size) != 300L) error("right_encoder")
    if (Observation.readBits_right_encoder(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_battery(data, data.size) != 1094975488L) error("battery")
    if (Observation.readBits_battery(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
}
