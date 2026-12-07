package example
import u2rosv2.platform.trossen.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_temps(data, data.size, 1) != 41L) error("temps")
    if (Observation.readBits_temps(data, data.size - 1, 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
}
