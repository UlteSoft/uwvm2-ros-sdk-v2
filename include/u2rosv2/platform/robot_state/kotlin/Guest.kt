package wros.robot_state

object StateGuest {
    fun connect(profile: UInt, frame_bytes: UInt) = Guest.connect(profile.toInt(), frame_bytes.toInt())
    fun poll() = Guest.poll()
    fun disconnect() = Guest.disconnect()
    fun size() = Guest.size()
    fun byteAt(index: UInt) = Guest.byteAt(index.toInt())
    fun read(field: UInt, index: UInt, octet: UInt) = Guest.read(field.toInt(), index.toInt(), octet.toInt())
}
