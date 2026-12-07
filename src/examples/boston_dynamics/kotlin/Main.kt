package example
import u2rosv2.platform.boston_dynamics.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_x(data, data.size, 1) != 3204448256L) error("x")
    if (Observation.readBits_x(data, data.size - 1, 1) != null) error("trunc")
    if (Observation.readBits_y(data, data.size, 1) != 1067450368L) error("y")
    if (Observation.readBits_y(data, data.size - 1, 1) != null) error("trunc")
    if (Observation.readBits_z(data, data.size, 1) != 1061158912L) error("z")
    if (Observation.readBits_z(data, data.size - 1, 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
}
