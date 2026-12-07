package u2rosv2.platform.dobot
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_is_enable(data: ByteArray, len: Int): Long? = Observation.readBits_is_enable(data, len)
    fun readBits_is_connected(data: ByteArray, len: Int): Long? = Observation.readBits_is_connected(data, len)
}
