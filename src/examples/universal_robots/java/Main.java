package example;
import u2rosv2.platform.universal_robots.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_status = Observation.readBits_status(data, data.length);
        if (v_status == null || v_status.longValue() != 3L) throw new RuntimeException("status");
        if (Observation.readBits_status(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
        check(new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x03});
    }
}
