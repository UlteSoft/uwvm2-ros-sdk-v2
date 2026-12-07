package example
import u2rosv2.platform.limx.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_estimate_height(data, data.size) != 4603804719079489536L) error("estimate_height")
    if (Observation.readBits_estimate_height(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_header_seq(data, data.size) != 524L) error("header_seq")
    if (Observation.readBits_header_seq(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
}
