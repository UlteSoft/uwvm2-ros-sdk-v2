package u2rosv2.platform.booster
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_rpy(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_rpy(data, len, index)
    fun readBits_gyro(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_gyro(data, len, index)
    fun readBits_acc(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_acc(data, len, index)
}
