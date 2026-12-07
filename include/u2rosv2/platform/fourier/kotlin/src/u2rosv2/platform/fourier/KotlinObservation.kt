package u2rosv2.platform.fourier
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_timestamp(data: ByteArray, len: Int): Long? = Observation.readBits_timestamp(data, len)
    fun readBits_q(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_q(data, len, index)
    fun readBits_q_dot(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_q_dot(data, len, index)
    fun readBits_lf_touch(data: ByteArray, len: Int): Long? = Observation.readBits_lf_touch(data, len)
    fun readBits_rf_touch(data: ByteArray, len: Int): Long? = Observation.readBits_rf_touch(data, len)
}
