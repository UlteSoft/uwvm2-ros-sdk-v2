package wros.robot_state;
import org.teavm.interop.Import;

/** Single-owner client. int arguments carry the low 32 bits of unsigned values. */
public final class Guest {
    private Guest() {}
    @Import(name = "wros_guest_connect")
    public static native int connect(int profile, int frame_bytes);
    @Import(name = "wros_guest_poll")
    public static native int poll();
    @Import(name = "wros_guest_disconnect")
    public static native int disconnect();
    @Import(name = "wros_guest_size")
    public static native int size();
    @Import(name = "wros_guest_byte")
    public static native int byteAt(int index);
    @Import(name = "wros_guest_read")
    public static native double read(int field, int index, int octet);
}
