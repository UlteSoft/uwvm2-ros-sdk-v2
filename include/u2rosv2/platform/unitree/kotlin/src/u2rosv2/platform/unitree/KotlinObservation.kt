package u2rosv2.platform.unitree
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_soc(data: ByteArray, len: Int): Long? = Observation.readBits_soc(data, len)
    fun readBits_current(data: ByteArray, len: Int): Long? = Observation.readBits_current(data, len)
    fun readBits_cycle(data: ByteArray, len: Int): Long? = Observation.readBits_cycle(data, len)
    fun readBits_cell_vol(data: ByteArray, len: Int, index: Int): Long? = Observation.readBits_cell_vol(data, len, index)
}
