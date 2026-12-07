package u2rosv2.platform.nvidia
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_left_ticks(data: ByteArray, len: Int): Long? = Observation.readBits_left_ticks(data, len)
    fun readBits_right_ticks(data: ByteArray, len: Int): Long? = Observation.readBits_right_ticks(data, len)
    fun readBits_encoder_timestamp(data: ByteArray, len: Int): Long? = Observation.readBits_encoder_timestamp(data, len)
}
