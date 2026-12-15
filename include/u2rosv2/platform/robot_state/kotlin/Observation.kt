package wros.robot_state

fun readState(data: ByteArray, profile: Long, field: Observation.Field,
              index: Int = 0, octet: Int = 0): Double? {
    val value = Observation.readState(data, profile, field, index, octet)
    return if (value.isNaN()) null else value
}
