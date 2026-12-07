package u2rosv2.platform.robotis
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_bumper(data: ByteArray, len: Int): Long? = Observation.readBits_bumper(data, len)
    fun readBits_left_encoder(data: ByteArray, len: Int): Long? = Observation.readBits_left_encoder(data, len)
    fun readBits_right_encoder(data: ByteArray, len: Int): Long? = Observation.readBits_right_encoder(data, len)
    fun readBits_battery(data: ByteArray, len: Int): Long? = Observation.readBits_battery(data, len)
}
