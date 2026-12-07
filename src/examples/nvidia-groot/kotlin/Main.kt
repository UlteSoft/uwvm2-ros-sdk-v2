package example
import u2rosv2.platform.nvidia_groot.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_eef_9d(data, data.size, 1) != 1040187392L) error("eef_9d")
    if (Observation.readBits_eef_9d(data, data.size - 1, 1) != null) error("trunc")
    if (Observation.readBits_gripper_position(data, data.size) != 1061158912L) error("gripper_position")
    if (Observation.readBits_gripper_position(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_joint_position(data, data.size, 1) != 3196059648L) error("joint_position")
    if (Observation.readBits_joint_position(data, data.size - 1, 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
}
