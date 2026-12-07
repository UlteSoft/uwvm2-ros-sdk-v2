package u2rosv2.platform.ros1
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_data_sec(data: ByteArray, len: Int): Long? = Observation.readBits_data_sec(data, len)
    fun readBits_data_nsec(data: ByteArray, len: Int): Long? = Observation.readBits_data_nsec(data, len)
}
