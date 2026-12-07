package u2rosv2.platform.trossen
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_temps(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_temps(data, len, index)
}
