package u2rosv2.platform.agibot
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_position(data: ByteArray, len: Int): Long? = Observation.readBits_position(data, len)
    fun readBits_velocity(data: ByteArray, len: Int): Long? = Observation.readBits_velocity(data, len)
    fun readBits_effort(data: ByteArray, len: Int): Long? = Observation.readBits_effort(data, len)
    fun readBits_error_code(data: ByteArray, len: Int): Long? = Observation.readBits_error_code(data, len)
}
