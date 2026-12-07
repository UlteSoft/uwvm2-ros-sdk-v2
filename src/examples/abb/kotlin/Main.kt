package example
import u2rosv2.platform.abb.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_x(data, data.size) != 1095237632L) error("x")
    if (Observation.readBits_x(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_y(data, data.size) != 3224371200L) error("y")
    if (Observation.readBits_y(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_z(data, data.size) != 1056964608L) error("z")
    if (Observation.readBits_z(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
}
