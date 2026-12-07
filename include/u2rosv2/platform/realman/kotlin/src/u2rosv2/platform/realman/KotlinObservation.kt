package u2rosv2.platform.realman
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_joint_error(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_joint_error(data, len, index)
    fun readBits_dof(data: ByteArray, len: Int): Long? = Observation.readBits_dof(data, len)
}
