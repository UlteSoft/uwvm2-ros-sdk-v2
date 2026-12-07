package example;
import u2rosv2.platform.dobot.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_is_enable = Observation.readBits_is_enable(data, data.length);
        if (v_is_enable == null || v_is_enable.longValue() != 0L) throw new RuntimeException("is_enable");
        if (Observation.readBits_is_enable(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_is_connected = Observation.readBits_is_connected(data, data.length);
        if (v_is_connected == null || v_is_connected.longValue() != 1L) throw new RuntimeException("is_connected");
        if (Observation.readBits_is_connected(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
        check(new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01});
    }
}
