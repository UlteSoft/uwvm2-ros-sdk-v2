package example;
import u2rosv2.platform.ros2.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_sec = Observation.readBits_sec(data, data.length);
        if (v_sec == null || v_sec.longValue() != 4294967294L) throw new RuntimeException("sec");
        if (Observation.readBits_sec(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_nanosec = Observation.readBits_nanosec(data, data.length);
        if (v_nanosec == null || v_nanosec.longValue() != 300000000L) throw new RuntimeException("nanosec");
        if (Observation.readBits_nanosec(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
        check(new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xff, (byte)0xff, (byte)0xff, (byte)0xfe, (byte)0x11, (byte)0xe1, (byte)0xa3, (byte)0x00});
    }
}
