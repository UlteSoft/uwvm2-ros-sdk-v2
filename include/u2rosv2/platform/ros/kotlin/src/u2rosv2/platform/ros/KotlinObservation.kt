package u2rosv2.platform.ros
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_x(data: ByteArray, len: Int): Long? = Observation.readBits_x(data, len)
    fun readBits_y(data: ByteArray, len: Int): Long? = Observation.readBits_y(data, len)
    fun readBits_z(data: ByteArray, len: Int): Long? = Observation.readBits_z(data, len)
    fun readBits_w(data: ByteArray, len: Int): Long? = Observation.readBits_w(data, len)
}
