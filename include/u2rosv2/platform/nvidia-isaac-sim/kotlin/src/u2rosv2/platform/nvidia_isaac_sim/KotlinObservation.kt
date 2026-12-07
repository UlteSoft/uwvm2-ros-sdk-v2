package u2rosv2.platform.nvidia_isaac_sim
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_clock_sec(data: ByteArray, len: Int): Long? = Observation.readBits_clock_sec(data, len)
    fun readBits_clock_nanosec(data: ByteArray, len: Int): Long? = Observation.readBits_clock_nanosec(data, len)
}
