package example
import u2rosv2.platform.unitree.Observation
private fun check(data: ByteArray) {
    if (Observation.readBits_soc(data, data.size) != 85L) error("soc")
    if (Observation.readBits_soc(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_current(data, data.size) != 4294966046L) error("current")
    if (Observation.readBits_current(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_cycle(data, data.size) != 42L) error("cycle")
    if (Observation.readBits_cycle(data, data.size - 1) != null) error("trunc")
    if (Observation.readBits_cell_vol(data, data.size, 1) != 3980L) error("cell_vol")
    if (Observation.readBits_cell_vol(data, data.size - 1, 1) != null) error("trunc")
}
fun main() {
    check(Observation.sampleFrame())
    check(byteArrayOf(0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x55.toByte(), 0xff.toByte(), 0xff.toByte(), 0xfb.toByte(), 0x1e.toByte(), 0x00.toByte(), 0x2a.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x0f.toByte(), 0x8c.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte(), 0x00.toByte()))
}
