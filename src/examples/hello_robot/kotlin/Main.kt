package example
import u2rosv2.platform.hello_robot.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_ax(data, data.size) != 1056964608L) error("ax")
    if (Observation.readBits_ax(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_az(data, data.size) != 1092091904L) error("az")
    if (Observation.readBits_az(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_a0(data, data.size) != 65416L) error("a0")
    if (Observation.readBits_a0(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_single_tap_count(data, data.size) != 513L) error("single_tap_count")
    if (Observation.readBits_single_tap_count(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_timestamp(data, data.size) != 305419896L) error("timestamp")
    if (Observation.readBits_timestamp(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
}
