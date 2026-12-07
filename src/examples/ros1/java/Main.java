package example;
import u2rosv2.platform.ros1.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_data_sec = Observation.readBits_data_sec(data, data.length);
        if (v_data_sec == null || v_data_sec.longValue() != 301L) throw new RuntimeException("data_sec");
        if (Observation.readBits_data_sec(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_data_nsec = Observation.readBits_data_nsec(data, data.length);
        if (v_data_nsec == null || v_data_nsec.longValue() != 750000000L) throw new RuntimeException("data_nsec");
        if (Observation.readBits_data_nsec(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
    }
}
