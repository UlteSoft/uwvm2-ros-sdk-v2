package u2rosv2.platform.wasi
object KotlinObservation {
    fun sampleFrame(): ByteArray = Observation.sampleFrame()
    fun readBits_fs_filetype(data: ByteArray, len: Int): Long? = Observation.readBits_fs_filetype(data, len)
    fun readBits_fs_flags(data: ByteArray, len: Int): Long? = Observation.readBits_fs_flags(data, len)
    fun readBits_fs_rights_base(data: ByteArray, len: Int): Long? = Observation.readBits_fs_rights_base(data, len)
    fun readBits_fs_rights_inheriting(data: ByteArray, len: Int): Long? = Observation.readBits_fs_rights_inheriting(data, len)
}
