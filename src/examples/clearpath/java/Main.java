package example;
import u2rosv2.platform.clearpath.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_state = Observation.readBits_state(data, data.length);
        if (v_state == null || v_state.longValue() != 3L) throw new RuntimeException("state");
        if (Observation.readBits_state(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
    }
}
