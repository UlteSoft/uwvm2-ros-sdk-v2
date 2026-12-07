package u2rosv2.platform.doosan
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_level(data: ByteArray, len: Int): Long? = Observation.readBits_level(data, len)
    fun readBits_group(data: ByteArray, len: Int): Long? = Observation.readBits_group(data, len)
    fun readBits_index(data: ByteArray, len: Int): Long? = Observation.readBits_index(data, len)
}
