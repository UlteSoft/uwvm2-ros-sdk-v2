package u2rosv2.platform.elephant
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_status(data: ByteArray, len: Int): Long? = Observation.readBits_status(data, len)
    fun readBits_pin1(data: ByteArray, len: Int): Long? = Observation.readBits_pin1(data, len)
    fun readBits_pin2(data: ByteArray, len: Int): Long? = Observation.readBits_pin2(data, len)
}
