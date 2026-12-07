package u2rosv2.platform.pal
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_charge_state(data: ByteArray, len: Int): Long? = Observation.readBits_charge_state(data, len)
    fun readBits_battery_percentage(data: ByteArray, len: Int): Long? = Observation.readBits_battery_percentage(data, len)
}
