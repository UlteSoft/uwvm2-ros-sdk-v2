package example;
import u2rosv2.platform.ufactory.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_digital_1 = Observation.readBits_digital_1(data, data.length);
        if (v_digital_1 == null || v_digital_1.longValue() != 1L) throw new RuntimeException("digital_1");
        if (Observation.readBits_digital_1(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_digital_2 = Observation.readBits_digital_2(data, data.length);
        if (v_digital_2 == null || v_digital_2.longValue() != 0L) throw new RuntimeException("digital_2");
        if (Observation.readBits_digital_2(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_analog_1 = Observation.readBits_analog_1(data, data.length);
        if (v_analog_1 == null || v_analog_1.longValue() != 1067450368L) throw new RuntimeException("analog_1");
        if (Observation.readBits_analog_1(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_analog_2 = Observation.readBits_analog_2(data, data.length);
        if (v_analog_2 == null || v_analog_2.longValue() != 1080033280L) throw new RuntimeException("analog_2");
        if (Observation.readBits_analog_2(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
    }
}
