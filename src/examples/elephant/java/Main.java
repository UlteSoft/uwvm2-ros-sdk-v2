package example;
import u2rosv2.platform.elephant.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_status = Observation.readBits_status(data, data.length);
        if (v_status == null || v_status.longValue() != 1L) throw new RuntimeException("status");
        if (Observation.readBits_status(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_pin1 = Observation.readBits_pin1(data, data.length);
        if (v_pin1 == null || v_pin1.longValue() != 255L) throw new RuntimeException("pin1");
        if (Observation.readBits_pin1(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_pin2 = Observation.readBits_pin2(data, data.length);
        if (v_pin2 == null || v_pin2.longValue() != 2L) throw new RuntimeException("pin2");
        if (Observation.readBits_pin2(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
    }
}
