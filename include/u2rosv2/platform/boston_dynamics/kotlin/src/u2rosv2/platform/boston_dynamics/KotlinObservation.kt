package u2rosv2.platform.boston_dynamics
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_x(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_x(data, len, index)
    fun readBits_y(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_y(data, len, index)
    fun readBits_z(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_z(data, len, index)
}
