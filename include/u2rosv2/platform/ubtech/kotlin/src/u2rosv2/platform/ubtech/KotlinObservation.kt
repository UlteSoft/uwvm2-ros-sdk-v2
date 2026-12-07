package u2rosv2.platform.ubtech
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_confidence(data: ByteArray, len: Int): Long? = Observation.readBits_confidence(data, len)
    fun readBits_pose_pose_position_z(data: ByteArray, len: Int): Long? = Observation.readBits_pose_pose_position_z(data, len)
}
