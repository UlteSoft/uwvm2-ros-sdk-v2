package u2rosv2.platform.fanuc
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_force_x(data: ByteArray, len: Int): Long? = Observation.readBits_force_x(data, len)
    fun readBits_force_z(data: ByteArray, len: Int): Long? = Observation.readBits_force_z(data, len)
    fun readBits_moment_z(data: ByteArray, len: Int): Long? = Observation.readBits_moment_z(data, len)
    fun readBits_fs_type(data: ByteArray, len: Int): Long? = Observation.readBits_fs_type(data, len)
}
