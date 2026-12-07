package u2rosv2.platform.yaskawa
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_number(data: ByteArray, len: Int): Long? = Observation.readBits_number(data, len)
    fun readBits_sub_code(data: ByteArray, len: Int): Long? = Observation.readBits_sub_code(data, len)
    fun readBits_datetime_sec(data: ByteArray, len: Int): Long? = Observation.readBits_datetime_sec(data, len)
    fun readBits_datetime_nanosec(data: ByteArray, len: Int): Long? = Observation.readBits_datetime_nanosec(data, len)
}
