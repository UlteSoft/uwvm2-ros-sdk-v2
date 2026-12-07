package example;
import u2rosv2.platform.hello_robot.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_ax = Observation.readBits_ax(data, data.length);
        if (v_ax == null || v_ax.longValue() != 1056964608L) throw new RuntimeException("ax");
        if (Observation.readBits_ax(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_az = Observation.readBits_az(data, data.length);
        if (v_az == null || v_az.longValue() != 1092091904L) throw new RuntimeException("az");
        if (Observation.readBits_az(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_a0 = Observation.readBits_a0(data, data.length);
        if (v_a0 == null || v_a0.longValue() != 65416L) throw new RuntimeException("a0");
        if (Observation.readBits_a0(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_single_tap_count = Observation.readBits_single_tap_count(data, data.length);
        if (v_single_tap_count == null || v_single_tap_count.longValue() != 513L) throw new RuntimeException("single_tap_count");
        if (Observation.readBits_single_tap_count(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_timestamp = Observation.readBits_timestamp(data, data.length);
        if (v_timestamp == null || v_timestamp.longValue() != 305419896L) throw new RuntimeException("timestamp");
        if (Observation.readBits_timestamp(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
    }
}
