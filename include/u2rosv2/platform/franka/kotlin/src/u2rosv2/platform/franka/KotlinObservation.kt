package u2rosv2.platform.franka
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_position(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_position(data, len, index)
    fun readBits_desired_position(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_desired_position(data, len, index)
    fun readBits_commanded_position(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_commanded_position(data, len, index)
    fun readBits_commanded_velocity(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_commanded_velocity(data, len, index)
    fun readBits_commanded_acceleration(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_commanded_acceleration(data, len, index)
}
