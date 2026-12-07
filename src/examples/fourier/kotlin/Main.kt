package example
import u2rosv2.platform.fourier.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_timestamp(data, data.size) != 4294967302L) error("timestamp")
    if (Observation.readBits_timestamp(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_q(data, data.size, 1) != -4629700416936869888L) error("q")
    if (Observation.readBits_q(data, data.size - 1, 1) != null) error("trunc")
    if (Observation.readBits_q_dot(data, data.size, 1) != 4602678819172646912L) error("q_dot")
    if (Observation.readBits_q_dot(data, data.size - 1, 1) != null) error("trunc")
    if (Observation.readBits_lf_touch(data, data.size) != 4598175219545276416L) error("lf_touch")
    if (Observation.readBits_lf_touch(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_rf_touch(data, data.size) != 4604930618986332160L) error("rf_touch")
    if (Observation.readBits_rf_touch(data, data.size - 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
}
