package u2rosv2.platform.nvidia_groot
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_eef_9d(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_eef_9d(data, len, index)
    fun readBits_gripper_position(data: ByteArray, len: Int): Long? = Observation.readBits_gripper_position(data, len)
    fun readBits_joint_position(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_joint_position(data, len, index)
}
