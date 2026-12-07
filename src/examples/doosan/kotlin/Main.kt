package example
import u2rosv2.platform.doosan.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_level(data, data.size) != 2L) error("level")
    if (Observation.readBits_level(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_group(data, data.size) != 3L) error("group")
    if (Observation.readBits_group(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_index(data, data.size) != 4294967289L) error("index")
    if (Observation.readBits_index(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
}
