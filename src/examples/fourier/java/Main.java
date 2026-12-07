package example;
import u2rosv2.platform.fourier.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_timestamp = Observation.readBits_timestamp(data, data.length);
        if (v_timestamp == null || v_timestamp.longValue() != 4294967302L) throw new RuntimeException("timestamp");
        if (Observation.readBits_timestamp(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_q = Observation.readBits_q(data, data.length, 1);
        if (v_q == null || v_q.longValue() != -4629700416936869888L) throw new RuntimeException("q");
        if (Observation.readBits_q(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
        Long v_q_dot = Observation.readBits_q_dot(data, data.length, 1);
        if (v_q_dot == null || v_q_dot.longValue() != 4602678819172646912L) throw new RuntimeException("q_dot");
        if (Observation.readBits_q_dot(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
        Long v_lf_touch = Observation.readBits_lf_touch(data, data.length);
        if (v_lf_touch == null || v_lf_touch.longValue() != 4598175219545276416L) throw new RuntimeException("lf_touch");
        if (Observation.readBits_lf_touch(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_rf_touch = Observation.readBits_rf_touch(data, data.length);
        if (v_rf_touch == null || v_rf_touch.longValue() != 4604930618986332160L) throw new RuntimeException("rf_touch");
        if (Observation.readBits_rf_touch(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
    }
}
