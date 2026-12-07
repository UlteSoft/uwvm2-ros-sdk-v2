package example;
import u2rosv2.platform.leju.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_voltage = Observation.readBits_voltage(data, data.length);
        if (v_voltage == null || v_voltage.longValue() != 48750L) throw new RuntimeException("voltage");
        if (Observation.readBits_voltage(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_current = Observation.readBits_current(data, data.length);
        if (v_current == null || v_current.longValue() != 4294965196L) throw new RuntimeException("current");
        if (Observation.readBits_current(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_percentage = Observation.readBits_percentage(data, data.length);
        if (v_percentage == null || v_percentage.longValue() != 65L) throw new RuntimeException("percentage");
        if (Observation.readBits_percentage(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_temperatures = Observation.readBits_temperatures(data, data.length, 1);
        if (v_temperatures == null || v_temperatures.longValue() != 65533L) throw new RuntimeException("temperatures");
        if (Observation.readBits_temperatures(data, data.length - 1, 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
    }
}
