package u2rosv2.platform.kinova
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_feedback_id_identifier(data: ByteArray, len: Int): Long? = Observation.readBits_feedback_id_identifier(data, len)
    fun readBits_jitter_comm(data: ByteArray, len: Int): Long? = Observation.readBits_jitter_comm(data, len)
    fun readBits_voltage(data: ByteArray, len: Int): Long? = Observation.readBits_voltage(data, len)
    fun readBits_temperature_motor(data: ByteArray, len: Int): Long? = Observation.readBits_temperature_motor(data, len)
}
