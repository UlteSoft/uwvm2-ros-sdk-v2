package u2rosv2.platform.universal_robots
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_status(data: ByteArray, len: Int): Long? = Observation.readBits_status(data, len)
}
