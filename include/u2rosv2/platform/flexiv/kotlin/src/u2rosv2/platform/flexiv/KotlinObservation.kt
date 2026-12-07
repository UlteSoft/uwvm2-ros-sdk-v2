package u2rosv2.platform.flexiv
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_pin(data: ByteArray, len: Int): Long? = Observation.readBits_pin(data, len)
    fun readBits_state(data: ByteArray, len: Int): Long? = Observation.readBits_state(data, len)
}
