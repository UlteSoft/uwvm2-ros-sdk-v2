package example;
import u2rosv2.platform.nvidia_isaac_sim.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_clock_sec = Observation.readBits_clock_sec(data, data.length);
        if (v_clock_sec == null || v_clock_sec.longValue() != 5L) throw new RuntimeException("clock_sec");
        if (Observation.readBits_clock_sec(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_clock_nanosec = Observation.readBits_clock_nanosec(data, data.length);
        if (v_clock_nanosec == null || v_clock_nanosec.longValue() != 62500000L) throw new RuntimeException("clock_nanosec");
        if (Observation.readBits_clock_nanosec(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
        check(new byte[]{(byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x05, (byte)0x03, (byte)0xb9, (byte)0xac, (byte)0xa0});
    }
}
