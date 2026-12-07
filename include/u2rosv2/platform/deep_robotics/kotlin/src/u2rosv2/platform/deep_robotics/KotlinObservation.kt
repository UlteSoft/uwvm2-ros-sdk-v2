package u2rosv2.platform.deep_robotics
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_roll(data: ByteArray, len: Int): Long? = Observation.readBits_roll(data, len)
    fun readBits_yaw(data: ByteArray, len: Int): Long? = Observation.readBits_yaw(data, len)
    fun readBits_omega_z(data: ByteArray, len: Int): Long? = Observation.readBits_omega_z(data, len)
    fun readBits_acc_z(data: ByteArray, len: Int): Long? = Observation.readBits_acc_z(data, len)
}
