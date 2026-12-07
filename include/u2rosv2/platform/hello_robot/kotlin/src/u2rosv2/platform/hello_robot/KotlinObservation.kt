package u2rosv2.platform.hello_robot
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_ax(data: ByteArray, len: Int): Long? = Observation.readBits_ax(data, len)
    fun readBits_az(data: ByteArray, len: Int): Long? = Observation.readBits_az(data, len)
    fun readBits_a0(data: ByteArray, len: Int): Long? = Observation.readBits_a0(data, len)
    fun readBits_single_tap_count(data: ByteArray, len: Int): Long? = Observation.readBits_single_tap_count(data, len)
    fun readBits_timestamp(data: ByteArray, len: Int): Long? = Observation.readBits_timestamp(data, len)
}
