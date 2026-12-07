package u2rosv2.platform.agilex
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_soc(data: ByteArray, len: Int): Long? = Observation.readBits_soc(data, len)
    fun readBits_battery_voltage(data: ByteArray, len: Int): Long? = Observation.readBits_battery_voltage(data, len)
    fun readBits_battery_current(data: ByteArray, len: Int): Long? = Observation.readBits_battery_current(data, len)
    fun readBits_alarm_status_1(data: ByteArray, len: Int): Long? = Observation.readBits_alarm_status_1(data, len)
}
