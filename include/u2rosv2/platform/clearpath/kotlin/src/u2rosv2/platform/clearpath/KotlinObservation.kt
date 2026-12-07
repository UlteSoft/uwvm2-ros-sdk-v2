package u2rosv2.platform.clearpath
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_state(data: ByteArray, len: Int): Long? = Observation.readBits_state(data, len)
}
