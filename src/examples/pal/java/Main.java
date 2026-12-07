package example;
import u2rosv2.platform.pal.Observation;
public final class Main {
    private static void check(byte[] data) {
        Long v_charge_state = Observation.readBits_charge_state(data, data.length);
        if (v_charge_state == null || v_charge_state.longValue() != 3L) throw new RuntimeException("charge_state");
        if (Observation.readBits_charge_state(data, data.length - 1) != null) throw new RuntimeException("trunc");
        Long v_battery_percentage = Observation.readBits_battery_percentage(data, data.length);
        if (v_battery_percentage == null || v_battery_percentage.longValue() != 1116143616L) throw new RuntimeException("battery_percentage");
        if (Observation.readBits_battery_percentage(data, data.length - 1) != null) throw new RuntimeException("trunc");
    }
    public static void main(String[] args) {
        check(Observation.sampleFrame());
    }
}
