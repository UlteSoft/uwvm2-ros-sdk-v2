package u2rosv2.platform.leju
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_voltage(data: ByteArray, len: Int): Long? = Observation.readBits_voltage(data, len)
    fun readBits_current(data: ByteArray, len: Int): Long? = Observation.readBits_current(data, len)
    fun readBits_percentage(data: ByteArray, len: Int): Long? = Observation.readBits_percentage(data, len)
    fun readBits_temperatures(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_temperatures(data, len, index)
}
