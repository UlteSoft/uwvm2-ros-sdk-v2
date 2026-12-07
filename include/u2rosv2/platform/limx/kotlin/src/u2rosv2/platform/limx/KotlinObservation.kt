package u2rosv2.platform.limx
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_estimate_height(data: ByteArray, len: Int): Long? = Observation.readBits_estimate_height(data, len)
    fun readBits_header_seq(data: ByteArray, len: Int): Long? = Observation.readBits_header_seq(data, len)
}
