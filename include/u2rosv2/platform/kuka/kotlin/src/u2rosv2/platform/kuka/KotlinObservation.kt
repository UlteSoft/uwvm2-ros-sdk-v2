package u2rosv2.platform.kuka
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_cycle_time(data: ByteArray, len: Int): Long? = Observation.readBits_cycle_time(data, len)
    fun readBits_drives_powered(data: ByteArray, len: Int): Long? = Observation.readBits_drives_powered(data, len)
    fun readBits_guard_stop(data: ByteArray, len: Int): Long? = Observation.readBits_guard_stop(data, len)
    fun readBits_operation_mode(data: ByteArray, len: Int): Long? = Observation.readBits_operation_mode(data, len)
}
