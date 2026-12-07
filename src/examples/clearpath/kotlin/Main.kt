package example
import u2rosv2.platform.clearpath.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_state(data, data.size) != 3L) error("state")
    if (Observation.readBits_state(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
}
