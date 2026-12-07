package u2rosv2.platform.nvidia_isaac_ros
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_rank(data: ByteArray, len: Int): Long? = Observation.readBits_rank(data, len)
    fun readBits_dims(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_dims(data, len, index)
}
