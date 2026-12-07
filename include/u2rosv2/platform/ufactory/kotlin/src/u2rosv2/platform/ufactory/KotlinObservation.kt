package u2rosv2.platform.ufactory
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_digital_1(data: ByteArray, len: Int): Long? = Observation.readBits_digital_1(data, len)
    fun readBits_digital_2(data: ByteArray, len: Int): Long? = Observation.readBits_digital_2(data, len)
    fun readBits_analog_1(data: ByteArray, len: Int): Long? = Observation.readBits_analog_1(data, len)
    fun readBits_analog_2(data: ByteArray, len: Int): Long? = Observation.readBits_analog_2(data, len)
}
