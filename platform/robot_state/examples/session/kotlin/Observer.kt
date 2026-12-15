import wros.robot_state.StateGuest as guest

fun main() {
    var status: Int
    do { status = guest.connect(3985133563u, 8192u) } while (status == 11)
    check(status == 0)
    do { status = guest.poll() } while (status == 11)
    val ok = status == 0 && guest.size() > 0 && guest.byteAt(0u) == 87 && guest.read(0u, 0u, 0u) == 2.0
    do { status = guest.disconnect() } while (status == 11)
    check(ok && status == 0 && guest.size() == 0)
}
