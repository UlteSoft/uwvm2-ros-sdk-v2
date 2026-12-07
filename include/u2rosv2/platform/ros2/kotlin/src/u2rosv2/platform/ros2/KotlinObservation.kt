package u2rosv2.platform.ros2
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_sec(data: ByteArray, len: Int): Long? = Observation.readBits_sec(data, len)
    fun readBits_nanosec(data: ByteArray, len: Int): Long? = Observation.readBits_nanosec(data, len)
}
